library(ggplot2)
library(dplyr)

# Load iris dataset
data("iris")

# 1) Scatter Plot
scatter_plot <- ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width, color = Species)) +
  geom_point(size = 3) +
  labs(
    title = "Scatter Plot: Sepal Length vs Sepal Width",
    x = "Sepal Length",
    y = "Sepal Width"
  ) +
  theme_minimal()

# 2) Pie Chart
iris_species_count <- iris %>%
  group_by(Species) %>%
  summarise(Count = n())

pie_chart <- ggplot(iris_species_count, aes(x = "", y = Count, fill = Species)) +
  geom_col(width = 1, color = "white") +
  coord_polar(theta = "y") +
  labs(title = "Pie Chart: Distribution of Iris Species") +
  theme_void() +
  scale_fill_brewer(palette = "Set2")

# 3) Improved High-Low Chart
iris_range <- iris %>%
  group_by(Species) %>%
  summarise(
    MinPetal = min(Petal.Length),
    MaxPetal = max(Petal.Length)
  )

high_low_chart <- ggplot(iris_range, aes(x = Species)) +
  geom_segment(aes(x = Species, xend = Species, y = MinPetal, yend = MaxPetal), size = 1.5, color = "blue") +  # vertical line
  geom_point(aes(y = MinPetal), color = "red", size = 4) +    # low point
  geom_point(aes(y = MaxPetal), color = "green", size = 4) +  # high point
  labs(
    title = "High-Low Chart: Petal Length Range by Species",
    x = "Species",
    y = "Petal Length"
  ) +
  theme_minimal()

# PRINT ALL PLOTS==
print(scatter_plot)
print(pie_chart)
print(high_low_chart)
