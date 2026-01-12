library(ggplot2)

employee <- read.csv("C:/Users/IT-30/Downloads/DATASETS/employee_salary_dataset.csv", stringsAsFactors = TRUE)

numeric_col <- "Monthly_Salary"
categorical_col <- "Department"

hist_plot <- ggplot(employee, aes_string(x = numeric_col)) +
  geom_histogram(bins = 25, fill = "steelblue", color = "black") +
  labs(title = paste("Histogram of", numeric_col), x = numeric_col, y = "Frequency") +
  theme_minimal()

box_plot <- ggplot(employee, aes_string(x = categorical_col, y = numeric_col, fill = categorical_col)) +
  geom_boxplot() +
  labs(title = paste(numeric_col, "Distribution by", categorical_col), x = categorical_col, y = numeric_col) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  scale_fill_brewer(palette = "Pastel1")

print(hist_plot)
print(box_plot)

