# Module 1 - Programming Fundamentals
# Workshop 1 - Foundations
# Author: Amal Shahanas

# Basic calculations
5 + 10
20 / 4
3 * 6

# Creating variables
species <- "Coral"
depth <- 15
temperature <- 27.5

# Creating a vector
depths <- c(5, 10, 15, 20, 25)

# Basic functions
mean(depths)
max(depths)
min(depths)

# Creating a marine science data frame
marine_data <- data.frame(
  Depth = depths,
  Temperature = c(29, 28, 27, 26, 25)
)

print(marine_data)
# Workshop 2 - Data Visualisation

library(ggplot2)

# Scatter plot
ggplot(marine_data, aes(x = Depth, y = Temperature)) +
  geom_point(color = "blue", size = 3) +
  geom_line(color = "blue") +
  labs(
    title = "Temperature at Different Depths",
    x = "Depth (m)",
    y = "Temperature (°C)"
  ) +
  theme_minimal()

# Save the graph
ggsave("output/temperature_depth.png",
       width = 7, height = 5)
# Boxplot using the built-in iris dataset

ggplot(iris, aes(x = Species, y = Sepal.Length,
                 fill = Species)) +
  geom_boxplot() +
  labs(
    title = "Sepal Length by Species",
    x = "Species",
    y = "Sepal Length (cm)"
  ) +
  theme_minimal()

ggsave("output/species_boxplot.png",
       width = 7, height = 5)

print(last_plot())