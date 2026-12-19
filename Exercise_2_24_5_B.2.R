
# ==========================================
# Exercise 2.24.5_B.2
# Q-Q Plot of Student's t Distribution
# ==========================================

# Generate Student's t random variables

n <- 1500
df <- 20

x <- rt(n, df)

# Generate Q-Q Plot

qqnorm(
  x,
  main = "Q-Q Plot of Student's t Distribution",
  xlab = "Theoretical Normal Quantiles",
  ylab = "Sample Quantiles",
  pch = 19,
  col = "blue"
)

# Add a reference line

qqline(
  x,
  col = "red",
  lwd = 2
)

