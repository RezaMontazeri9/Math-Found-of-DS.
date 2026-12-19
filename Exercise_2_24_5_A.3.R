# ==========================================
# Exercise 2.24.5_A.3
# Q-Q Plot of Normal and Cauchy Samples
# ==========================================

# Generate Normal random variables
x <- rnorm(1000, mean = 0, sd = 1)

# Generate Cauchy random variables
y <- rcauchy(1200, location = 0, scale = 1)

# Generate Q-Q Plot
qqplot(
  x,
  y,
  main = "Normal vs Cauchy Q-Q Plot",
  xlab = "Normal Quantiles",
  ylab = "Cauchy Quantiles",
  pch = 19,
  col = "blue"
)
