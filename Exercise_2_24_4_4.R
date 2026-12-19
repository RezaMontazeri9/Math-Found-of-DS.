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

cat("Display the first rows\n\n")
head(pd)

joda()
#=======================================================
#=======================================================
step(2,"Checking Variables")


joda()
#=======================================================

cat("Checking variables — ")
cat("to ensure that the column names are correct")
cat("\n\n")

names(pd)

joda()
#=======================================================
#=======================================================

step(3,"Checking gender and age values")


joda()
#=======================================================


cat("Check Gender values\n\n")
unique(pd$Sex)

joda()
#=======================================================

cat("Check Age values\n\n")
unique(pd$Age)

joda()
#=======================================================

cat("An important point: our data contains multiple observations for each patient at different time points. Therefore, if we construct a frequency table directly from the entire dataset, the age and gender of each patient will be counted multiple times.")

joda()
#=======================================================

cat("We Should\n")
cat("Keep one record for each patient\n\n")
pd_demo <- unique(pd[, c("Cases", "Sex", "Age")])

str(pd_demo)

joda()
#=======================================================


cat("Check the number of patients\n\n")
nrow(pd_demo)

joda()
#=======================================================


cat("Check the number of unique patients\n\n")
length(unique(pd$Cases))


joda()
#=======================================================
#=======================================================

step(4,"Creating a gender frequency table")

joda()
#=======================================================


cat("Frequency table for Gender has been made\n\n")
gender_freq <- table(pd_demo$Sex)



joda()
#=======================================================


cat("Display the frequency table\n\n")
gender_freq



joda()
#=======================================================
#=======================================================

step(5,"Creating a Gender Probability Table")


joda()
#=======================================================

cat("Probability table for Gender has been made\n\n")
gender_prob <- prop.table(gender_freq)

joda()
#=======================================================

cat("Display the probability table\n\n")
gender_prob

joda()
#=======================================================
#=======================================================

step(6,"Constructing an age frequency table")

joda()
#=======================================================


cat("Frequency table for Age\n\n")
age_freq <- table(pd_demo$Age)

joda()
#=======================================================


cat("Display the frequency table\n\n")
age_freq


joda()
#=======================================================
#=======================================================

step(7,"Creating an Age-Probability Table")


joda()
#=======================================================

cat("Probability table for Age\n\n")
age_prob <- prop.table(age_freq)

joda()
#=======================================================


cat("Display the probability table\n\n")
age_prob

joda()
#=======================================================
#=======================================================

step(8,"Reviewing the Results")

joda()
#=======================================================


cat("Check total Gender frequency\n\n")
sum(gender_freq)

joda()
#=======================================================

cat("Check total Age frequency\n\n")
sum(age_freq)

joda()
#=======================================================

cat("Check total Gender probability\n\n")
sum(gender_prob)

joda()
#=======================================================

cat("Check total Age probability\n\n")
sum(age_prob)


joda()
#=======================================================

step(9,"Gender and Age Cross-tabulation")


joda()
#=======================================================

cat("Create a cross-tabulation\n\n")
gender_age_freq <- table(
  pd_demo$Sex,
  pd_demo$Age
)


joda()
#=======================================================


cat("Display the frequency table\n\n")
gender_age_freq


joda()
#=======================================================



step(10,"Gender and Age Joint Probability Table")


joda()
#=======================================================


cat("Calculate joint probabilities\n\n")
gender_age_prob <- prop.table(gender_age_freq)

joda()
#=======================================================

cat("Display the probability table\n\n")
round(gender_age_prob, 4)


joda()
#=======================================================


























