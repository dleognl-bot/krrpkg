# 3 - (a)

set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
ftrue = function(x) sin(2*pi*x) + 0.5*cos(8*pi*x)
y = ftrue(X[,1]) + rnorm(n, sd = 0.1)

grid_x = seq(-1, 1, length.out = 300)
true_y = ftrue(grid_x)

plot(X[,1], y,
     main = "Simulated Data and True Function",
     xlab = "x",
     ylab = "y",
     pch = 16,
     col = "black")

lines(grid_x, true_y,
      col = "red", lwd = 2)

legend("topright",
       legend = c("Observed data", "True function"),
       col = c("black", "red"),
       pch = c(16, NA),
       lty = c(NA, 1))

