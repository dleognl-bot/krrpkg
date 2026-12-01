
# krrpkg

## 1. Package Description

This package implements Kernel Ridge Regression (KRR)
using the Gaussian kernel.

- krr_fit(): Fits a KRR model.
- predict(): Predicts values for new data.

## 2. Load the Package

```r
library(krrpkg)
```

## 3. Data Simulation

```r
set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
ftrue = function(x) sin(2*pi*x) + 0.5*cos(4*pi*x)
y = ftrue(X[,1]) + rnorm(n, sd = 0.1)
```

## 4. Model Fitting

```r
fit = krr_fit(X, y, rho = 10, lambda = 0.0001)
```

## 5. Prediction

```r
n_new = 300
X_new = matrix(seq(-1, 1, len = n_new), ncol = 1)
y_pred = predict(fit, X_new)
```

## 6. Visualization

```r
plot(X[,1], y,
     main = "Kernel Ridge Regression",
     xlab = "x", ylab = "y")

lines(X_new[,1], y_pred,
      col = "blue", lwd = 2)

lines(X_new[,1], ftrue(X_new[,1]),
      col = "red", lwd = 2, lty = 2)

legend("topright",
       legend = c("KRR fit", "True function"),
       col = c("blue", "red"),
       lty = c(1, 2), lwd = 2)
```

The blue line represents the fitted KRR regression curve,
and the red dashed line represents the true function.
