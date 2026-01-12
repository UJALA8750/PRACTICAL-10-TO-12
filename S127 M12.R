data("mtcars")

numeric_cols <- c("mpg", "disp", "hp", "drat", "wt", "qsec")

mtcars_numeric <- mtcars[, numeric_cols]

cor_matrix <- cor(mtcars_numeric, use = "complete.obs")

print(cor_matrix)

install.packages("corrplot") # run only if not installed
library(corrplot)

corrplot(cor_matrix, method = "color", type = "upper", addCoef.col = "black", tl.col = "black", tl.srt = 45)

