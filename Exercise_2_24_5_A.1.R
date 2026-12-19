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


cat("In the R language, there is a function called `rnorm()` that is used to generate random variables from a normal distribution.")
cat("\n\n\t==> ")
cat("rnorm(n, mean, sd) <==")

n=1000
mean=0
sd=1
x <- rnorm(n, mean, sd)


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


joda()
#=======================================================
#=======================================================

step(3,"Plotting a histogram")

joda()
#=======================================================

cat("We expect the graph to have a roughly bell-shaped appearance. Go ahead and take a look inside the PDF file yourself.\n\n")

hist(
  x,
  main = "Standard Normal Distribution",
  xlab = "Values",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)


joda()
#=======================================================

cat(" My power and internet just went out, but I can still get some work done offline.\n")
cat(" What looks like a single exercise is actually several exercises combined; the textbook often lists them all in just one line.\n")
cat(" I doubt the professor will ever read what I’m writing here.\n")
cat(" I’ve decided to include everything directly within my code as much as possible—it makes everything more cohesive.\n")


joda()
#=======================================================















