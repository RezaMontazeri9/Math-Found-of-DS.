
############################################################
# Exercise 2.24.2
# Long-to-Wide Data Format Translation
# Book: Data Science and Predictive Analytics
############################################################


############################################################
# STEP 1: Define the joda() function
############################################################

joda <- function() {
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
} ;joda()

cat("STEP 1: The joda() function has been defined.\n")
joda()


############################################################
# STEP 2: Load the original dataset
############################################################

pd <- read.csv(
    "SOCR_PD_BiomedBigMetadata.csv",
    header = TRUE
)

cat("STEP 2: The original dataset has been loaded.\n")
joda()


############################################################
# STEP 3: Display the first rows of the dataset
############################################################

cat("STEP 3: Displaying the first rows of the dataset:\n")
head(pd)
joda()


############################################################
# STEP 4: Display the structure of the dataset
############################################################

cat("STEP 4: Displaying the structure of the dataset:\n")
str(pd)
joda()


############################################################
# STEP 5: Display the names of all variables
############################################################

cat("STEP 5: Displaying the names of all variables:\n")
names(pd)
joda()


############################################################
# STEP 6: Display the dimensions of the original dataset
############################################################

cat("STEP 6: Displaying the dimensions of the original dataset:\n")
dim(pd)
joda()


############################################################
# STEP 7: Display the number of observations at each time
############################################################

cat("STEP 7: Displaying the number of observations at each time:\n")
table(pd$Time)
joda()


############################################################
# STEP 8: Select five variables and two identifiers
############################################################

pd_small <- pd[, c(
    "Cases",
    "Time",
    "UPDRS_part_I",
    "UPDRS_part_II",
    "UPDRS_part_III",
    "Weight",
    "Age"
)]

cat("STEP 8: Seven selected columns:\n")
head(pd_small)
joda()


############################################################
# STEP 9: Convert Long format to Wide format
############################################################

pd_wide <- reshape(
    pd_small,
    idvar = "Cases",
    timevar = "Time",
    direction = "wide"
)

cat("STEP 9: Displaying the Wide-format dataset:\n")
head(pd_wide)
joda()


############################################################
# STEP 10: Check the dimensions of both datasets
############################################################

cat("STEP 10: Dimensions of the Long-format dataset:\n")
dim(pd_small)
joda()

cat("Dimensions of the Wide-format dataset:\n")
dim(pd_wide)
joda()


############################################################
# STEP 11: Count the number of unique patients
############################################################

cat("STEP 11: Number of unique patients:\n")
length(unique(pd$Cases))
joda()


############################################################
# STEP 12: Check missing values in the Wide dataset
############################################################

cat("STEP 12: Total number of missing values:\n")
sum(is.na(pd_wide))
joda()


############################################################
# STEP 13: Export the Wide-format dataset to CSV
############################################################

write.csv(
    pd_wide,
    "SOCR_PD_Wide.csv",
    row.names = FALSE
)

cat("STEP 13: The Wide-format dataset has been exported.\n")
joda()


############################################################
# END OF EXERCISE 2.24.2
############################################################

cat("Exercise 2.24.2 completed successfully!\n")
joda()

