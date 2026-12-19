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



joda()
#=======================================================
#=======================================================

step(2,"Calculating the average age")


joda()
#=======================================================

cat("Calculate the mean age\n\n")
mean_age <- mean(pd$Age)

print(mean_age)


joda()
#=======================================================


step(3,"Calculating the correlation between age and weight")

joda()
#=======================================================

cat("Calculate correlation between Age and Weight\n\n")
correlation <- cor(pd$Age, pd$Weight)

print(correlation)


joda()
#=======================================================

















