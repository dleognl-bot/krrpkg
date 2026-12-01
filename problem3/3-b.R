# 3 - (b)

library(shiny)

source("krr_fit.R")
source("krr_predict.R")

set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
ftrue = function(x) sin(2*pi*x) + 0.5*cos(8*pi*x)
y = ftrue(X[,1]) + rnorm(n, sd = 0.1)

X_new = matrix(seq(-1, 1, length.out = 300), ncol = 1)

ui = fluidPage(
  titlePanel("Kernel Ridge Regression"),

  sidebarLayout(
    sidebarPanel(
      sliderInput("rho", "Rho:",
                  min = 0.1, max = 100,
                  value = 10, step = 0.1),

      sliderInput("lambda", "Lambda:",
                  min = 0.0001, max = 1,
                  value = 0.0001, step = 0.0001)
    ),

    mainPanel(
      plotOutput("krrPlot")
    )
  )
)

server = function(input, output){

  output$krrPlot = renderPlot({

    fit = krr_fit(X, y,
                  rho = input$rho,
                  lambda = input$lambda)

    y_pred = predict(fit, X_new)

    plot(X[,1], y,
         main = "Kernel Ridge Regression",
         xlab = "x", ylab = "y",
         pch = 16, col = "black")

    lines(X_new[,1], ftrue(X_new[,1]),
          col = "red", lwd = 2)

    lines(X_new[,1], y_pred,
          col = "blue", lwd = 2)

    legend("topright",
           legend = c("Observed data",
                      "True function",
                      "KRR fit"),
           col = c("black", "red", "blue"),
           pch = c(16, NA, NA),
           lty = c(NA, 1, 1))
  })
}

shinyApp(ui = ui, server = server)
