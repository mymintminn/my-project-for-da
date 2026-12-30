# basic calculation
1+1
2*2
3/2
6-4

# power : **
2 ** 2
2 ** 5
2 ** 20

## 5 core concepts about R programming
# 1. variable
# 2. data type: number, character, logical, date, factor
# 3. data structure: vector, matrix, list, df
# 4. control flow: if, for, while
# 5. function

## Variable
income <- 50000
expense <- 32000
saving <- income - expense

## snake case my_name_is_toy
my_name <- "toy"
age <- 38
university <- "Kasetsart University"


## common issue

# have not run
my_fav_book <- "How to be better at almost everything"

my_fav_book


# future value

money <- 50000
interest <- 0.05 ## 5/100
year <- 10

future_money <- money * (1+interest)**year

print(future_money)

## remove variable

rm(age)
rm(expense)

## Data Type
## number, character, logical, date, factor

gpa <- 3.41
gmat_score <- 670 # full 1000
age <- 38

## checking data type

# Is this numeric
is.numeric(gpa)
is.numeric("toy")

# Is this character
is.character("Toy")

# Is this logical
is.logical(TRUE)
is.logical(FALSE)

# character
my_nickname <- "toy"
my_fullname <- "kasidis"
my_fav_book <- "The Almanack of Naval"
city <- "Bangkok"

#logical
movie_lover <- TRUE
are_you_busy_next_week <- FALSE

## date
## how to create date in R
today_date <- "2026-10-10" #character

## convert string to date
today_date <- as.Date("2026-10-10") #date
class(today_date)

## R is case sensitive
"hello" == "Hello"

1+1 == 2
2*2 > 3
5-2 <= 2
9+9 != 20
9+9 != 18

!TRUE
!FALSE


## Data Structure

## factor / categorical data / dimesion

# [1] Factor
# vector, list, matrix, dataframe



## 1. Vector

1:100
5:20

#replicate
emoji <- rep("🎁", 100)
emoji

#concat
emoji <- c("🖼", "🎀", "🪞", "🧸")

friends <- c("pare", "ter", "jayjay", "yinyin")

ages <- c(24, 23, 26, 26)

beef_lover <- c(TRUE, FALSE, TRUE, FALSE)

# subset: get element from a structure

# [1] subset by position

friends[1]
friends[c(1,4)]

emoji[2]
emoji[1:2]
emoji[1:3]
emoji[3:4]

emoji[c(1,4)]
emoji[c(2,4)]

## [2] subset by condition

ages
ages < 25

friends[ages < 25]

# behind the scenes
friends[ c(T,T,F,F)]
# be able to use " T / F " instead TRUE/ FALSE

friends[ages == 24]

friends[ages > 25]
friends[!(ages < 25)]

## [3] subset by name
## c(name = value)
food <- c(hamburger = 10, fries = 5, coke = 3)
food

# 1. by position
food[1]
food[2]

# 2. by condition
food[food < 10]

# 3. by name
food["hamburger"]
food["fries"]
food["coke"]

# %in%
ages
friends[ages %in% 23:24]
friends[ages %in% c(23,24) ]

## factor / categorical data / dimension

# unorder factor
customers <- c("TH", "KR", "KR", "CH", "CH")
## class() > checking data type
class(customer) #character

customers <- factor(c("TH", "KR", "KR", "CH", "CH"))
class(customers) #factor
customers

# frequency table

table(customers)

# ordered factor
## temperature

temp <- c("hot", "hot", "cold", "warm")

# factor with order > levels
temp <- factor(temp, levels = c("cold",
                                "warm",
                                "hot"),
               ordered = TRUE)

temp

## ordered vs. unordered
## book genres is unordered factor

## [2] Matrix
matrix(1:4)

matrix(1:4, ncol=2)

matrix(1:4, ncol=2, byrow = TRUE)

matrix(1:25, ncol=5, byrow = TRUE)

matrix(friends, ncol=4)

m1 <-  matrix(1:4, ncol=2)
# element wise computation
m1 + 100
m1 * 5

paste("Hi!", toupper(friends))

## [3] List

my_fav_book <- list(
  name = "How to be better at almost everything",
  year = 2019,
  rating = 4.6,
  pages = 229,
  publisher = "Penguins",
  topics = c("Stoeic", "Generalism", "Meta Skillls"),
  related_books = list(
    book2 = "Naval",
    book3 = "The Trivium"
  )
)
my_fav_book$name

my_fav_book$year

my_fav_book$publisher

my_fav_book$topics

my_fav_book$topics[1]
my_fav_book$topics[2]
my_fav_book$topics[3]


my_fav_book$related_books$book2
my_fav_book$related_books$book3

## List
my_fav_book$name
my_fav_book[["name"]]

my_fav_book$publisher
my_fav_book[["publisher"]]

### the most common data structure for DA
### [4] Data Frame == Google Sheet Table

### combine vectors to a data frame

friends_id <- 1:4
friends <- c("Pare", "Ter", "Jayjay", "Yinyin")
ages <- c(24, 23, 26, 26)
beef_lover <- c(T, F, T, F)
movie_lover <- c(T, F, T, F)
cities <- c("Tokyo", "Bangkok", "London", "Seoul")

df <- data.frame(
  friends_id,
  friends,
  ages,
  beef_lover,
  movie_lover,
  cities
)

# checking length
length(friends)

#df
df
View(df)

## basic functions to work with dataframe

View(df)

# preview structure
str(df)

dim(df)

nrow(df)
ncol(df)

## subset data frame
# all column
df[1:2, ]

# all row
df[ ,2:3]


df[1:2, 1:3]
df[c(1,3,4), 5:6]
df[c(1,3,4), c(2,5,6)]

df$friends
df$cities

df[df$cities == "Bangkok", ]
df[df$cities %in% c("London", "Bangkok"), ]
df[df$movie_lover, ]
df[df$ages == 24, ]
df[df$ages == 24, 2 ]

### create new column in a dataframe

df$ai_score <- c(800, 750, 950, 920)
df

## remove column
df$cities <- NULL
df

## update column
df$ai_score <- df$ai_score + 10
df

### create new row in a dataframe

joe <- c(5, "Joe", 28, FALSE, FALSE, 990)

## append row
df <- rbind(df, joe)
df

## remove last 2 row
df <- df[1:5, ]

## end dataframe

## [4] + [5] control flow, function
## if for while

score <- 45

#1
if (score >= 80) {
  print("A")
} else {
  print("Other Grades")
}


#2
if (score >= 80) {
  print("A")
} else if (score >= 70) {
  print("B")
}  else if (score >= 60) {
    print("C")
} else if (score >= 50) {
  print("D")
} else {
  print("F")
}


## function take input and return output

#1
grade <- function(score) {
  if (score >= 80) {
    return("Passed")
  } else {
    return("Failed")
  }
}

grade(85)
grade(75)


#2
## function does not need input at all

hello <- function() {
  return("Hello World")
}

hello()
hello
## ถ้าเรียก hello จะเป็นการเรียก object ว่าคืออะไรเฉยๆ

hello_name <- function(name) {
  return(paste("Hello!", name))
}

hello_name("minminz")

#4 : default argument

hello_name <- function(name = "John Doe") {
  return(paste("Hello!", name))
}

hello_name()
hello_name("John Wick")

## for / while

nums <- c(5, 8, 10, 12, 20)

## num จะใช้เป็นอะไรก็ได้ > i, a , etc

for (num in nums) {
  print(num*2)
}

## ventorization
nums*2

paste("Hello!", c("Toy", "John", "Marry"))


## Even or Odd Number
nums <- c(1, 2, 5, 8, 10, 13)

## additional
## หารไม่ลงตัว เศษเหลือเท่าไหร่
## %% is mod (modulo operator)
5 %% 2
5 %% 3
5 %% 5

even_odd_check <- function(number) {
  if (number %% 2 == 0) {
    return("Even")
  } else {
    return("Odd")
  }
}

even_odd_check(10)
even_odd_check(9)

for (num in nums) {
  print(even_odd_check(num))
}

# simple way
nums %% 2 == 0

ifelse(nums %% 2 == 0, "Even","Odd")

## For Loop is not required so much in R

## While Loop
## While true do something


while(TRUE) {
  print("I love R")
}

count <- 0

while (count < 5) {
  print("I love R!")
  ### update count variable
  count <- count + 1
}

## the last function
## how can we get data from a user
## readline() : เก็บ dataในรูปแบบ character ออกมา
## ถ้าเก็บเป็นตัวเลข ต้อง as.numeric() ให้เป็นเลข

user_name <- readline("What is your username: ")
age <- as.numeric(readline("How old are you: "))

## function to check username and password

login_check <- function() {
  print("Welcome to R Sprint!")
  username <- readline("Username: ")
  password <- readline("password: ")
  if (username == "minminz" & password == "123456") {
    return("Log in successfully") 
  } else {
      return("Please try again.")
    }
  }

login_check()
