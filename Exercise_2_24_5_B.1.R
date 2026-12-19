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


n <- 1500
df <- 20

x <- rt(n, df)

head(x)

mean(x)

sd(x)

summary(x)

length(x)

hist(
  x,
  main = "Student's t Distribution",
  xlab = "Values",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)
