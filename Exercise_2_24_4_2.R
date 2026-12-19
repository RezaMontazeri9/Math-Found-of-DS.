#========================================================

joda <- function(){
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
} ;joda()

#========================================================

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)

#========================================================

selected_cases <- pd[
  pd$L_caudate_ComputeArea < 600,
]

cat("Cases with L_caudate_ComputeArea < 600 Founded:\n") ;joda()

#========================================================

cat("Display the selected cases:\n")

head(selected_cases) ;joda()

#========================================================

cat("Display unique subject identifiers:\n\n")

unique(selected_cases$Cases) ;joda()

#========================================================


cat("Count selected observations:\n\n")

nrow(selected_cases) ;joda()

#========================================================

cat("Count unique subjects:\n\n")

length(unique(selected_cases$Cases)) ;joda()

#========================================================

cat("Check the selected values:\n\n")

summary(selected_cases$L_caudate_ComputeArea) ;joda()

#========================================================



