# 1 - (a),(c)

#' Kernel Ridge Regression Fitting
#'
#' @description Fits a kernel ridge regression model
#' using the Gaussian kernel.
#' @param X Input data matrix.
#' @param y Response vector.
#' @param rho Gaussian kernel parameter.
#' @param lambda Regularization parameter.
#' @return A list of class krr containing coefficients,
#' fitted values, rho, X, and y.
#' @rdname fit
#' @export


krr_fit = function(X, y, rho = 1, lambda = 0.0001){


n = nrow(X)
K = matrix(0, ncol = n, nrow = n)

  for(i in 1:n){
    for(j in 1:n){
      K[i, j] = exp(-rho * sum((X[i, ] - X[j, ])^2))
    }
  }


coef_hat = solve(K + diag(lambda, n), y)


rslt = list(
    coefficients = coef_hat,
    fitted_values = K %*% coef_hat,
    rho = rho,
    X = X,
    y = y
  )

  class(rslt) = "krr"

  return(rslt)
}

