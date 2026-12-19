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

step(1,"Generating random variables in R")


joda()
#=======================================================
#=======================================================


cat("If you want to find out what going on more go and check the log file")
cat("\nthe one that i writed.")

n <- 1200
location <- 0
scale <- 1

x <- rcauchy(n, location, scale)


joda()
#=======================================================
#=======================================================


step(2,"Reviewing the generated data")

joda()
#=======================================================

cat("\nDisplay the first observations\n\n")
head(x)

cat("\nCalculate the mean\n\n")
mean(x)

cat("\nCalculate the standard deviation\n\n")
sd(x)

cat("\nStatistical summary\n\n")
summary(x)

cat("the lenth of the random number that we generated\n\n")
length(x)

joda()
#=======================================================
#=======================================================


step(3,"Plotting a histogram")

joda()
#=======================================================

cat("We are going to plot a histogram of the generated Cauchy random variables.\n\n")

cat("Unlike the normal distribution, the Cauchy distribution has heavy tails.\n")
cat("This means that extreme values are more likely to occur.\n\n")

hist(
  x,
  main = "Standard Cauchy Distribution",
  xlab = "Values",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

joda()
#=======================================================














