# ==========================================
# Exercise 3.17.1 A.3
# ALS Case Study: Plot selected features
# ==========================================

als <- read.csv("ALS_TrainingData_2223.csv", header = TRUE)

# بررسی سریع
str(als[, c("Age_mean", "ALSFRS_Total_max", "ALSFRS_slope", "Gender_mean")])

par(mfrow = c(2, 2))

# 1) Histogram of Age_mean
age <- als$Age_mean
age <- age[!is.na(age)]
hist(
  age,
  main = "Histogram of Age_mean",
  xlab = "Age_mean",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

# 2) Boxplot of ALSFRS_Total_max
boxplot(
  als$ALSFRS_Total_max,
  main = "Boxplot of ALSFRS_Total_max",
  ylab = "ALSFRS_Total_max",
  col = "lightgreen"
)

# 3) Density plot of ALSFRS_slope
slope <- als$ALSFRS_slope
slope <- slope[!is.na(slope)]
plot(
  density(slope),
  main = "Density of ALSFRS_slope",
  xlab = "ALSFRS_slope",
  ylab = "Density",
  col = "blue",
  lwd = 2
)

# 4) Boxplot of ALSFRS_Total_max by Gender group
als$Gender_factor <- factor(als$Gender_mean)
boxplot(
  ALSFRS_Total_max ~ Gender_factor,
  data = als,
  main = "ALSFRS_Total_max by Gender group",
  xlab = "Gender group",
  ylab = "ALSFRS_Total_max",
  col = c("lightpink", "lightblue")
)

par(mfrow = c(1, 1))


# ==========================================
# Exercise 3.17.1 B.3
# SOCR Knee Pain Data: Plot selected features
# ==========================================

knee <- read.csv("SOCR_Data_KneePainData_041409.csv", header = TRUE)

# View باید factor شود
knee$View <- factor(knee$View)

str(knee)
summary(knee)

par(mfrow = c(2, 3))

# 1) Histogram of x
hist(
  knee$x,
  main = "Histogram of x",
  xlab = "x",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

# 2) Histogram of Y
hist(
  knee$Y,
  main = "Histogram of Y",
  xlab = "Y",
  ylab = "Frequency",
  col = "lightgreen",
  border = "black"
)

# 3) Boxplot of x by View
boxplot(
  x ~ View,
  data = knee,
  main = "x by View",
  xlab = "View",
  ylab = "x",
  col = "lightyellow"
)

# 4) Boxplot of Y by View
boxplot(
  Y ~ View,
  data = knee,
  main = "Y by View",
  xlab = "View",
  ylab = "Y",
  col = "lightpink"
)

# 5) Scatterplot x vs Y, colored by View
cols <- rainbow(length(levels(knee$View)))

plot(
  knee$x,
  knee$Y,
  col = cols[as.numeric(knee$View)],
  pch = 19,
  main = "Scatterplot: x vs Y by View",
  xlab = "x",
  ylab = "Y"
)

legend(
  "topright",
  legend = levels(knee$View),
  col = cols,
  pch = 19,
  cex = 0.8
)

par(mfrow = c(1, 1))
