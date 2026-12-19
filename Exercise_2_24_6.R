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

cat("Generate Normal random variables\n\n")
x <- rnorm(1000, mean = 0, sd = 1)

cat("Generate Cauchy random variables\n\n")
y <- rcauchy(1200, location = 0, scale = 1)


cat("Generate t-student random variables")

z <- rt(1500, 20)

joda()
#=======================================================
#=======================================================

step(2,"Making new functions for mean")

joda()
#=======================================================


cat("My Super Special Function Has Been Defined")

my_mean <- function(x) {

  result <- sum(x) / length(x)

  return(result)
}



joda()
#=======================================================

cat("My Special Testing Fucntion Has Been Made")
testing <- function(x){
    my_result <- my_mean(x)
    r_result <- mean(x)
    cat("\tmy result:\t",my_result) 
    cat("\n\tR result:\t",r_result)
    cat("\n\tAre they the same? ",my_mean(x) == mean(x))
    # 1 means Yes But most systems write TURE or FALSE
    cat("\n\t______________________________\n")
}


joda()
#=======================================================
#=======================================================


step(3,"The promised time has come.\n\t\t  It is time to test My Super Special Funtions Vs. R\n\n")


joda()
#=======================================================

testing(x) ; testing(y) ; testing(z) ;cat("\n\n")


joda()
#=======================================================




















