glimpse(diamonds)

# 1. 
ggplot(diamonds %>% sample_n(size = 1000), 
       aes(x = carat, y = price, color = clarity)) +
  geom_point(size = 3, alpha = 0.5) +
  geom_smooth(method = "lm", col ="red") +
  scale_color_brewer(palette = "Spectral") +
  theme_minimal() +
  labs(title = "relationship between carat and price by clarity",
        x = "carat",
        y = "price USD",
caption = "correlation = 0.92 ")

cor(diamonds$carat, diamonds$price)

# 2.

ggplot(diamonds %>% sample_n(size = 1000),
       aes(x = color, fill = cut)) +
     geom_bar(position = "dodge") + 
     scale_fill_manual(values = c("blue","red", "purple", "pink", "grey")) +
     theme_minimal() +
    labs(title = "color diamonds by cut")

# 3.
install.packages("RColorBrewer")
library(RColorBrewer)

ggplot(diamonds %>% sample_n(size = 1000),
       aes(x = cut, y = price, fill = cut)) +
       geom_boxplot() +
       scale_fill_brewer(palette = "Spectral") +
       theme_minimal() +
       labs(title = "Diamond Price Distribution by cut")

# 4.

install.packages("ggthemes")
library(ggthemes)

ggplot(diamonds %>% sample_n(size = 1000),
       aes(carat, price, color=clarity)) +
  geom_point(size = 3, alpha=0.5 ) +
  scale_color_brewer(palette = "Spectral") +
  theme_excel_new() +
  facet_wrap(vars(clarity), ncol =2) +
  labs(title = "relationship between carat and price, separated by clarity level")


# 5.

# 3 variable case
ggplot(diamonds, aes(x = depth, y = carat, z = price)) +
  stat_summary_2d(fun = mean, bins = 20) +
  scale_fill_gradient(low = "skyblue", high = "darkblue") +
  theme_minimal() +
  labs(
    title = "Average Diamond Price by Depth and Carat",
    x = "Depth (%)",
    y = "Carat",
    fill = "Avg. Price (USD)")


# 2 variable case
ggplot(diamonds, aes(x = carat, y = price)) +
  geom_bin_2d(bins = 25) +
  scale_fill_gradient(low = "skyblue", high = "darkblue") +
  theme_minimal() +
  labs(
    title = "Diamond Distribution by carat and Price",
    x = "carat",
    y = "Price (USD)",
    fill = "Count")

# 6.
ggplot(diamonds %>% sample_n(1000), 
       aes(carat, price, color=cut)) +
  geom_point(size=1, alpha=0.7) +
  scale_color_manual(values = c("blue", "red", "orange", "salmon", "grey")) +
  theme_minimal() +
  facet_wrap(vars(cut), ncol = 2)


