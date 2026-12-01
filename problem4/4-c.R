# 4 - (c)

library(reticulate)
library(ggplot2)

source("4-b.R")

test = read.csv("test.csv")

actual = test$Species
predicted = as.vector(y_pred)


cm = table(Actual = actual,
           Predicted = predicted)

print(cm)


accuracy = mean(actual == predicted)

print(accuracy)


cm_df = as.data.frame(cm)

ggplot(cm_df, aes(x = Predicted, y = Actual)) +
  geom_point(aes(size = Freq), color = "blue") +
  labs(title = "Confusion Matrix",
       x = "Predicted Species",
       y = "Actual Species",
       size = "Count") +
  theme_minimal()
