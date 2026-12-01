# 2 - (a)

kernel_matrix_r = function(X, rho = 1){

  n = nrow(X)
  K = matrix(0, nrow = n, ncol = n)

  for(i in 1:n){
    for(j in 1:n){
      K[i, j] = exp(-rho * sum((X[i, ] - X[j, ])^2))
    }
  }

  return(K)
}
