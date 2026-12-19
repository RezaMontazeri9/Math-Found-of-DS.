
############################################################
# Exercise 2.24.4_1
# Data Stratification
############################################################

# Define the joda() function

joda <- function() {
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
} ;joda()

# Load the dataset

pd <- read.csv(
    "SOCR_PD_BiomedBigMetadata.csv",
    header = TRUE
)

cat("The SOCR Parkinson's Disease dataset has been loaded.")

joda()

############################################################

#Extract the first 10 subjects
first_10 <- unique(pd$Cases)[1:10]

cat("Display the first 10 subjects:\n")
first_10

joda()

############################################################

# Extract all observations of the first 10 subjects

pd_first_10 <- pd[pd$Cases %in% first_10, ]

cat("Display the extracted data:\n")
head(pd_first_10)

joda()

############################################################

cat("Check the number of unique subjects:\n")
length(unique(pd_first_10$Cases))   ;joda()

cat("Check the dimensions of the extracted dataset:\n")
dim(pd_first_10) ;joda()

cat("Display the subject identifiers:\n")
unique(pd_first_10$Cases) ;joda()

############################################################


























