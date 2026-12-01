# 1 - (b),(C)

#' Kernel Ridge Regression Prediction
#'
#' @description Calculates predicted values for new data
#' using a fitted KRR model.
#' @param object A fitted KRR model of class krr.
#' @param X_new New input data matrix.
#' @param ... Additional arguments.
#' @return A matrix of predicted response values.
#' @rdname predict
#' @importFrom stats predict
#' @export

predict.krr = function(object, X_new, ...){

  X = object$X
  n = nrow(X)

  n_new = nrow(X_new)
  K_new = matrix(0, ncol = n, nrow = n_new)

  for(i in 1:n_new){
    for(j in 1:n){
      K_new[i, j] = exp(-object$rho *
                          sum((X_new[i, ] - X[j, ])^2))
    }
  }

  pred_values = K_new %*% object$coefficients

  return(pred_values)
}
