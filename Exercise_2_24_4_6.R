
# ==========================================
# Exercise 2.24.4_6
# Histogram and Density Plot
# ==========================================

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv",
               header = TRUE)

# Select the variable
x <- pd$R_fusiform_gyrus_Volume

# Check the variable
summary(x)

# Check missing values
sum(is.na(x))

# ==========================================
# Histogram
# ==========================================

hist(
  x,
  main = "Histogram of Right Fusiform Gyrus Volume",
  xlab = "Right Fusiform Gyrus Volume",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

# ==========================================
# Density Plot
# ==========================================

plot(
  density(x, na.rm = TRUE),
  main = "Density Plot of Right Fusiform Gyrus Volume",
  xlab = "Right Fusiform Gyrus Volume",
  ylab = "Density",
  col = "blue",
  lwd = 2
)


# ==========================================

hist(
  x[!is.na(x)],
  main = "Histogram of Right Fusiform Gyrus Volume",
  xlab = "Right Fusiform Gyrus Volume",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

