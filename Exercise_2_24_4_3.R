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

cat("Dataset SOCR_PD_BiomedBigMetadata.csv has been loaded") ;joda()

#========================================================

cat("Subjects based on L_caudate_Volume sorted\n\n")

pd_sorted <- pd[
  order(pd$L_caudate_Volume),
]

joda()

#========================================================

cat("Display the first rows:\n\n")

head(pd_sorted) ;joda()

#========================================================

cat("Display the smallest values:\n\n")

head(pd_sorted$L_caudate_Volume)  ;joda()

#========================================================

cat("Display the largest values:\n\n")

tail(pd_sorted$L_caudate_Volume)  ;joda()


#========================================================
cat("Check the dimensions:\n\n")

dim(pd_sorted)  ;joda()

#========================================================


cat("Subjects in descending order Sorted\n\n")

pd_sorted_desc <- pd[
  order(pd$L_caudate_Volume, decreasing = TRUE),
]

#========================================================

cat("Display the first rows:\n\n")

head(pd_sorted_desc) ;joda()  ;joda()

#========================================================

cat("For each patient, the volume and gender remain constant across all their records.\nConsequently, each patient appears only once in the output, and the patients are ordered based on the specified volume.")  ;joda()

#========================================================

cat("All records Sorted by L_caudate_Volume:\n\n")
pd_sorted <- pd[
  order(pd$L_caudate_Volume),
] ;joda()

cat("Display the first sorted records:\n\n")
head(pd_sorted) ;joda()

#========================================================

cat("Here, we use duplicated() so that only the first record for each patient remains in the sorted data::\n\n")

#========================================================

cat("Keep only the first record of each subject\n\n")

pd_subject_sorted <- pd_sorted[
  !duplicated(pd_sorted$Cases),
  c("Cases", "L_caudate_Volume", "Sex")
]

joda()

#========================================================

cat("Row names Reseted\n\n")
rownames(pd_subject_sorted) <- NULL

joda()

#========================================================

cat("Display sorted subjects\n\n")
head(pd_subject_sorted) ;joda()



#========================================================

cat("Check the dimensions\n\n")
dim(pd_subject_sorted) ;joda()


#========================================================

cat("Display the smallest values\n\n")
head(pd_subject_sorted) ;joda()

#========================================================

cat("Display the largest values\n\n")
tail(pd_subject_sorted) ;joda()

#========================================================

cat("Check whether each subject appears only once\n\n")
anyDuplicated(pd_subject_sorted$Cases) ;joda()








