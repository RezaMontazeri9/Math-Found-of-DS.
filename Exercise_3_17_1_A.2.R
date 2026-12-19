joda <- function(){
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
}
#=======================================================

cat("\tyou can use this code even for part B.1\n")
cat("by replacing _ALS_TrainingData_2223.csv_\n\t")
cat("with _SOCR_Data_KneePainData_041409.csv_")

joda()
#=======================================================



#als <- read.csv("ALS_TrainingData_2223.csv", header = TRUE)
als <- read.csv("SOCR_Data_KneePainData_041409.csv", header = TRUE)

summary(als) ; joda()

dim(als)  ; joda()

str(als)


joda()
#=======================================================


cat("\tFrequency tables for categorical columns\n\t")
cat("we check each column one by one with a simple for loop)")

joda()
#=======================================================


for (i in 1:ncol(als)) {
  
  col_name <- names(als)[i]
  col_data <- als[[i]]
  
  # if the column is NOT numeric, print its frequency table
  if (!is.numeric(col_data)) {
    cat("\n=====", col_name, "=====\n")
    print(table(col_data, useNA = "ifany"))
  }
}


joda()
#=======================================================

cat("\tAll 101 variables in the ALS dataset are numerical.")


joda()
#=======================================================





