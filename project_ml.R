# 1. Predicting Total Customer Spending Using Demographics and Shopping Behavior (regression)

## Customer Personality Analysis

####### 0. install packages ########
install.packages(c("readr",
                   "readxl",
                   "googlesheets4",
                   "jsonlite",
                   "dplyr",
                   "sqldf",
                   "RSQLite"))

# load library
library(readr)
library(readxl)
library(googlesheets4)
library(jsonlite)
library(dplyr)
library(sqldf)
library(RSQLite)


######## 1. check data #########
customers

# 01 - Check dimensions
dim(customers)
# 02 - Check data structure
glimpse(customers) 
# 03 - Check data completeness
all(complete.cases(customers))
# 04 - Check total missing values
sum(is.na(customers))
# 05 - Check missing values by column
colSums(is.na(customers))
# 06 - Check duplicate rows
sum(duplicated(customers))
# 07 - Check duplicate customer IDs
sum(duplicated(customers$ID))
# 08 - Check categorical variables
table(customers$Education)
table(customers$Marital_Status)

# 09 check outliner
summary(customers)
boxplot(customers$Income)



######### 2. clean data ##########

# 01 - Remove 666,666 

customers<- customers %>%
  filter(Income != 666666 | is.na(Income))

summary(customers$Income)

# 02 - remove outliers in Year_Birth 

boxplot(customers$Year_Birth)

customers %>% 
  arrange(Year_Birth) %>%
  head(10)

customers <- customers %>%
  filter(!Year_Birth %in% c(1893,1899,1900))

# 03 - Handle missing values in Income

colSums(is.na(customers))

average_Income <- mean(customers$Income, na.rm = TRUE)

customers$Income <-replace(customers$Income, is.na(customers$Income), average_Income)

# 04 - Group unusual marital status categories into "Other"

customers <- customers %>%
             mutate(Marital_Status = ifelse(
               Marital_Status %in% c("Alone", "Absurd", "YOLO"),"other",
                                   Marital_Status))
table(customers$Marital_Status) 

# 05 - Convert data types
unique(customers$Education)
customers$Dt_Customer

## Use factor() instead of as.factor() when specifying levels and order
customers <- customers %>%
  mutate(Education = factor(Education, level = c("Basic",
                                                    "2n Cycle",
                                                    "Graduation",
                                                    "Master",
                                                    "PhD"),
                                                       ordered = TRUE),
    Dt_Customer = as.Date(Dt_Customer, "%d-%m-%y"),
    Marital_Status = as.factor(Marital_Status))

## check
glimpse(customers)
all(complete.cases(customers))
dim(customers)


####### 3. Model #########

install.packages(c(
  "caret",
  "randomForest",
  "rpart",
  "rpart.plot",
  "ggplot2"
))

library(caret)
library(randomForest)
library(rpart)
library(rpart.plot)
library(ggplot2)
library(dplyr)

# 3.1 Create new variables for model

customers <- customers %>%
  mutate(Age = 2014 - Year_Birth,
         Customer_tenure = as.numeric(as.Date("2014-06-29") - Dt_Customer),
         Spending =  MntWines +
           MntFruits +
           MntMeatProducts +
           MntFishProducts +
           MntSweetProducts +
           MntGoldProds)

colnames(customers)

# 3.2 Select Variables

cus <- customers %>%
  select(Spending,
         Age,
         Income,
         Education,
         Marital_Status,
         Kidhome,
         Teenhome,
         Customer_tenure,
         Recency,
         NumWebVisitsMonth,
         NumDealsPurchases
  )
glimpse(cus)

# 3.3 Try to test 3 model: lm / KNN / rf
# 1. Linear Regression Model (LM)

# [1] split data 80:20

set.seed(42)

n <- nrow(cus)
train_id <- sample(1:n, 0.8*n)

train_data <- cus[train_id, ]
test_data <- cus[-train_id, ]

nrow(train_data); nrow(test_data);nrow(train_data)+nrow(test_data)
# [2] train data

set.seed(42)

  # K-Fold Cross Validation (k=5)
ctrl <- trainControl(
  method = "cv",
  number = 5,
  verboseIter = TRUE
)

  # 2.1 linear regression model
lm_model_01 <- train(
  Spending ~ .,
  data = train_data,
  method = "lm",
  metric = "RMSE",
  
  # medianImpute: replaces NA with the median.
  # zv: Removes variables with only one unique value
  # nzv: Removes variables with zero variance or very low variability
  
  preProcess = c("medianImpute", "nzv"),
  na.action = na.pass,
  trControl = ctrl
)

# [3] Score 
lm_pred_01 <- predict(lm_model_01,
                   newdata = test_data,
                   na.action = na.pass)

lm_pred_01

# [4] Evaluate (test error)

test_RMSE_lm_01 = sqrt(mean((test_data$Spending - lm_pred_01)^2))
test_RMSE_lm_01

# 2. KNN

# [02] : train

# K-Fold Cross Validation (k=5)
ctrl <- trainControl(
  method = "cv",
  number = 5,
  verboseIter = TRUE
)

set.seed(42)
knn_model_01 <- train(
  Spending ~ .,
  data = train_data,
  method = "knn",
  metric = "RMSE",
  preProcess = c("medianImpute", "zv", "nzv", "center", "scale"),
  na.action = na.pass,
  trControl = ctrl,
  tuneLength = 5
)

# [03]: score

knn_pred_01 <- predict(knn_model_01,
                    newdata = test_data,
                    na.action = na.pass)

# [04]: evaluate

test_RMSE_knn_01 <- sqrt(mean((test_data$Spending-knn_pred_01)^2)) 
test_RMSE_knn_01

# Check the optimal number of neighbors (k)
knn_model_01$bestTune

# 3. Random Forest (rf)
# # [02] : train
ctrl <- trainControl(
  method = "cv",
  number = 5,
  verboseIter = TRUE
)

set.seed(42)

rf_model_01 <- train(
  Spending ~ .,
  data = train_data,
  method = "rf",
  metric = "RMSE",
  prePrecess = c("medianImpute", "nzv"),
  na.action = na.pass,
  trControl = ctrl,
  tuneLength = 5,
)
# [03]: score

rf_pred_01 <- predict(rf_model_01,
                   newdata = test_data,
                   na.action = na.pass)

# [04]: evaluate

test_RMSE_rf_01 <- sqrt(mean((test_data$Spending-rf_pred_01)^2)) 
test_RMSE_rf_01

##### compare #####
test_RMSE_lm_01; test_RMSE_knn_01; test_RMSE_rf_01

# Random Forest has the lowest  
# Random Forest was selected as the best-performing model in this case

# 2. Predicting Term Deposit Subscriptions in a Bank Telemarketing Campaign (Binary Classification)

##### 0. install packages #######

install.packages(c("readr",
                   "readxl",
                   "googlesheets4",
                   "jsonlite",
                   "dplyr",
                   "sqldf",
                   "RSQLite",
                   "caret",
                   "mlbench"))

# load library
library(readr)
library(readxl)
library(googlesheets4)
library(jsonlite)
library(dplyr)
library(sqldf)
library(RSQLite)
library(caret)
library(mlbench)

####### 1. check data  & 2. clean data #######
bank <- read_delim(
  "bank-additional.csv",
  delim = ";")

# rename Y
glimpse(bank)
bank <- bank %>%
  rename(subs = y)
# convert datatype
bank$subs <- factor(bank$subs, level = c("yes", "no"))

# check data
dim(bank)

sum(complete.cases(bank))

sum(is.na(bank))
colSums(is.na(bank))

sum(duplicated(bank))

table(bank$subs)
round(prop.table(table(bank$subs))*100,1)

# remove variable
bank$duration <- NULL

###### 3. modeling ######

# 01: split data

set.seed(42)
n <- nrow(bank)

train_id <- sample(1:n, 0.8*n)

train_data <- bank[train_id, ]
test_data <- bank[-train_id, ]
 
# check no of row
nrow(train_data); nrow(test_data)
sum(nrow(train_data),nrow(test_data))

## 1.  glm

# 02: train data

ctrl <- trainControl(
  method = "cv",
  number = 5,
  verboseIter = TRUE
)

set.seed(42)
logis_model_02 <- train(
  subs ~ .,
  data = train_data,
  method = "glm",
  family = binomial(),
  metric = "Accuracy",
  trControl = ctrl
)

# 03. score
logis_pred_02 <- predict(logis_model_02,
                       newdata = test_data)

# 04. evaluate

test_accuracy_glm_02 <- mean(test_data$subs == logis_pred_02)

# Confusion Matrix
glm_confusionMatrix_02 <- confusionMatrix(
                      data = logis_pred,
                      reference = test_data$subs,
                      positive = "yes"
)
glm_confusionMatrix_02$table

# Accuracy
glm_confusionMatrix_02$overall["Accuracy"]

# Sensitivity (Recall)
glm_confusionMatrix_02$byClass["Sensitivity"]

# Specificity
glm_confusionMatrix_02$byClass["Specificity"]

# Precision
glm_confusionMatrix_02$byClass["Precision"]

# F1-score
glm_confusionMatrix_02$byClass["F1"]

test_accuracy_glm_02

## 2.  KNN

 ## [02]: train data

ctrl <- trainControl(
  method = "cv",
  number = 5,
  verboseIter = TRUE
)

set.seed(42)

knn_model_02 <- train(
  subs ~ .,
  data = train_data,
  method = "knn",
  preProcess = c("zv", "center", "scale"),
  metric = "Accuracy",
  trControl = ctrl,
  tuneLength = 5
)
  
   ## [03]: Score

knn_pred_02 <- predict(knn_model_02,
                    newdata = test_data)

  ## [04]: Evaluate

test_accuracy_knn_02 <- mean(test_data$subs == knn_pred_02)

knn_confusionMatrix_02 <- confusionMatrix(
  data = knn_pred,
  reference = test_data$subs,
  positive = "yes")

knn_confusionMatrix_02$overall["Accuracy"]
knn_confusionMatrix_02$byClass["Sensitivity"]
knn_confusionMatrix_02$byClass["Specificity"]
knn_confusionMatrix_02$byClass["Precision"]
knn_confusionMatrix_02$byClass["F1"]

test_accuracy_knn_02

## 3.  random forest

  ## [02]: train data

ctrl <- trainControl(
  method = "cv",
  number = 5,
  verboseIter = TRUE
)

set.seed(42)

rf_moddel_02 <- train(
  subs ~ .,
  data = train_data,
  method = "ranger",
  metric = "Accuracy",
  trControl = ctrl,
)
 
  #[03]: score

rf_pred_02 <- predict(rf_moddel_02,
                   newdata = test_data,
                   )

  #[04]: evaluate
test_accuracy_rf_02 <- mean(test_data$subs == rf_pred_02)

rf_confusionMatrix_02 <- confusionMatrix(
  data = rf_pred_02,
  reference = test_data$subs,
  positive = "yes")

rf_confusionMatrix_02$overall["Accuracy"]
rf_confusionMatrix_02$byClass["Sensitivity"]
rf_confusionMatrix_02$byClass["Specificity"]
rf_confusionMatrix_02$byClass["Precision"]
rf_confusionMatrix_02$byClass["F1"]

test_accuracy_rf_02

### compare
test_accuracy_glm_02; test_accuracy_knn_02; test_accuracy_rf_02

glm_confusionMatrix_02$byClass[c("Sensitivity", "Precision", "F1")]
knn_confusionMatrix_02$byClass[c("Sensitivity", "Precision", "F1")]
rf_confusionMatrix_02$byClass[c("Sensitivity", "Precision", "F1")]

## Random Forest had the highest overall accuracy
## while logistic regression correctly identified a larger share of actual subscribers.



