joda <- function(){
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
}

#=======================================================


step <- function(n,s){
    cat("\t==> Step ")
    cat(n)
    cat(" <==\n\t\t")
    cat(s)
}

joda()

#=======================================================
#=======================================================

step(1,"Data Preparation")



joda()
#=======================================================
cat("Dataset loaded")
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv",
               header = TRUE)

#=======================================================
#=======================================================

step(2,"Variable Selection")



joda()
#=======================================================


cat("Select the variables")

x <- pd$L_fusiform_gyrus_Volume

y <- pd$R_fusiform_gyrus_Volume

joda()
#=======================================================
#=======================================================


step(3,"Plotting a scatter plot")

joda()
#=======================================================




cat("Create Scatterplot\n\n")

plot(
  x,
  y,
  main = "Left vs Right Fusiform Gyrus Volume",
  xlab = "Left Fusiform Gyrus Volume",
  ylab = "Right Fusiform Gyrus Volume",
  pch = 19,
  col = "blue"
)

joda()
#=======================================================
#=======================================================

step(4,"Correlation Analysis")

joda()
#=======================================================


cor(
  x,
  y,
  use = "complete.obs"
)


joda()
#=======================================================

plot(
  pd$L_fusiform_gyrus_Volume,
  pd$R_fusiform_gyrus_Volume,
  col = ifelse(pd$Sex == "1", "blue", "red"),
  # can you say what happend if we use Male instead of 1 ?
  pch = 19,
  xlab = "Left Fusiform Gyrus Volume",
  ylab = "Right Fusiform Gyrus Volume",
  main = "Scatterplot by Gender"
)

























