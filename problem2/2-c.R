# 2 - (c)

library(Rcpp)
library(microbenchmark)

source("kernel.R")
sourceCpp("kernel_cpp.cpp")


set.seed(923)

n = 1000
X = matrix(runif(n, 0, 1), ncol = 1)



K_R = kernel_matrix_r(X, rho = 1)
K_cpp = kernel_matrix_cpp(X, rho = 1)

all.equal(K_R, K_cpp)


benchmark_results = microbenchmark(
  R = kernel_matrix_r(X, rho = 1),
  Rcpp = kernel_matrix_cpp(X, rho = 1),
  times = 50,
  unit = "ms"
)

print(benchmark_results)


# 2 - (d)

result_table = summary(benchmark_results, unit = "ms")

print(result_table)

speedup = result_table$mean[1] / result_table$mean[2]

print(speedup)

write.csv(result_table,
          "benchmark_results.csv",
          row.names = FALSE)
