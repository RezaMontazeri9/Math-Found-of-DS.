
############################################################
# Exercise 2.24.3
# Data Frames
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


# Display the first rows of the Data Frame

cat("Displaying the first rows of the Data Frame:\n")

head(pd)

joda()


# Display the structure of the Data Frame

cat("Displaying the structure of the Data Frame:\n")

str(pd)

joda()


# Display the dimensions of the Data Frame

cat("Displaying the dimensions of the Data Frame:\n")

dim(pd)

joda()


# Select three features

selected_features <- pd[, c(
    "Age",
    "Weight",
    "UPDRS_part_III"
)]

cat("The selected features:\n")

head(selected_features)

joda()


# Compute the summary statistics

cat("Summary statistics of the selected features:\n")

summary(selected_features)

joda()


