# Book
    Data Science and Predictive Analytics
    Chapter 2 : 2.24.1, 2.24.2, 2.24.3, 2.24.4, 2.24.5, 2.24.6
    Chapter 3 : 3.17.1, 3.17.3

# Chapter 2
## 2.24.1
**Confirm that You Have Installed R/RStudio**
You should be able to download and load the Foundations of R code in RStudio and then run all the examples.

**DONE**

## 2.24.2
**Long-to-Wide Data Format Translation**
Load the SOCR Parkinson’s Disease data in the long-format`(http://wiki.socr.umich.edu/index.php/SOCR_Data_PD_BiomedBigMetadata#Data_Table)` and export it in the wide format. You can only do five variables you choose (not all), but note that there are several time observations for each subject. You can try using the *reshape* command.

**DONE**

include("Exercise_2_24_2.R")

### 1th Step
"Rvest" installation package

```r
install.packages("rvest")
library(rvest)
```
**DONE**

### 2th Step
My internet is working fine, and I have correctly installed R/RStudio along with the Rvest library. However, I’ve spent a great deal of time struggling with the codes below, but it just isn't working. The only solution is to go to that URL, save the page content as an HTML file, perform some operations on that file, and then convert it into a CSV.

```r
library(rvest)

url <- "https://wiki.socr.umich.edu/index.php/SOCR_Data_PD_BiomedBigMetadata"

wiki <- read_html(url)
```

```r
library(rvest)

wiki <- read_html(
  "https://wiki.socr.umich.edu/index.php/SOCR_Data_PD_BiomedBigMetadata"
)

pd_data <- html_table(
  html_elements(wiki, "table")[[1]]
)
```


```bash
curl -IL "https://wiki.socr.umich.edu/index.php/SOCR_Data_PD_BiomedBigMetadata"
```

There were many more codes, too, that I don't remember.

To access ‍‍‍‍`https://wiki.socr.umich.edu/index.php/SOCR_Data_PD_BiomedBigMetadata`, you must pass a test to prove you are not a robot.

### 3th Step

I downloaded the content from the link `https://wiki.socr.umich.edu/index.php/SOCR_Data_PD_BiomedBigMetadata` as HTML, even though the AI ​​disagreed with me.

The name of our downloaded file is ‍‍`SOCR Data PD BiomedBigMetadata - SOCR.html`

This file contains 40,109 lines—that’s a lot. To reduce its size, I need to remove a large portion of the lines and replace them with "..." so that I can send it to an AI. The goal is to have the AI ​​write a BASH script for me that converts the original file into a CSV.

### 4th Step

I deleted lines 300 through 39,400 and replaced them with `==> ... <==`.

The number of lines in the HTML file is still high; it currently contains 1,009 lines.

I also deleted everything from line 512 to the end.

Now, our HTML file has 511 lines.

Next, I want to remove the lines at the beginning.

I deleted lines 1 through 90.

Now, our HTML file has 422 lines.

I saved the changes I made in `test.html.txt`.

The original HTML file remains untouched.

### 5th Step

I saved the code provided by the AI ​​into a file named `html_to_csv.sh`.

The `html_to_csv.sh` file itself contains 167 lines of code.

I ran the command `bash html_to_csv.sh` from within the same directory.

The file `SOCR_PD_BiomedBigMetadata.csv` was generated.

I verified the dataset, and it was correct.

Finally, I was able to obtain this dataset.

### 6th Step

I have selected these five features from `SOCR_PD_BiomedBigMetadata.csv`:
*UPDRS_part_I*: Assessment of the first part of Parkinson's symptoms
*UPDRS_part_II*: Assessment of daily living activities
*UPDRS_part_III*: Motor assessment of the patient
*Weight*: Patient's weight
*Age*: Patient's age

The identifier for each patient is 'Cases', and the time variable is 'Time'.


### 7th Step


```r

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)

# Display the first rows
head(pd)

# Check the structure of the dataset
str(pd)
```

### 8th Step

```r
# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)


names(pd)

dim(pd)

table(pd$Time)

```

OUTPUT:
```
 [1] "Cases"                        "L_caudate_ComputeArea"       
 [3] "L_caudate_Volume"             "R_caudate_ComputeArea"       
 [5] "R_caudate_Volume"             "L_putamen_ComputeArea"       
 [7] "L_putamen_Volume"             "R_putamen_ComputeArea"       
 [9] "R_putamen_Volume"             "L_hippocampus_ComputeArea"   
[11] "L_hippocampus_Volume"         "R_hippocampus_ComputeArea"   
[13] "R_hippocampus_Volume"         "cerebellum_ComputeArea"      
[15] "cerebellum_Volume"            "L_lingual_gyrus_ComputeArea" 
[17] "L_lingual_gyrus_Volume"       "R_lingual_gyrus_ComputeArea" 
[19] "R_lingual_gyrus_Volume"       "L_fusiform_gyrus_ComputeArea"
[21] "L_fusiform_gyrus_Volume"      "R_fusiform_gyrus_ComputeArea"
[23] "R_fusiform_gyrus_Volume"      "Sex"                         
[25] "Weight"                       "Age"                         
[27] "Dx"                           "chr12_rs34637584_GT"         
[29] "chr17_rs11868035_GT"          "UPDRS_part_I"                
[31] "UPDRS_part_II"                "UPDRS_part_III"              
[33] "Time"                        
[1] 1128   33

  0   6  12  18 
282 282 282 282 

```


### 9th Step

"Joda" is inspired by a Persian word that means "separator."

I use "joda" to keep the items I want to print separate from one another.

In my opinion, "joda()" is a function that R is sorely lacking; in fact, R should execute it automatically after completing a set of commands.

```r
joda <- function(){
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
} ;joda()

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)


names(pd) ;joda()

dim(pd) ;joda()

table(pd$Time) ;joda()
```

By doing this, we examine the column names, the dimensions of the dataset, and the number of observations at each time point.


OUTPUT:
```
______________________________________________________________________

 [1] "Cases"                        "L_caudate_ComputeArea"       
 [3] "L_caudate_Volume"             "R_caudate_ComputeArea"       
 [5] "R_caudate_Volume"             "L_putamen_ComputeArea"       
 [7] "L_putamen_Volume"             "R_putamen_ComputeArea"       
 [9] "R_putamen_Volume"             "L_hippocampus_ComputeArea"   
[11] "L_hippocampus_Volume"         "R_hippocampus_ComputeArea"   
[13] "R_hippocampus_Volume"         "cerebellum_ComputeArea"      
[15] "cerebellum_Volume"            "L_lingual_gyrus_ComputeArea" 
[17] "L_lingual_gyrus_Volume"       "R_lingual_gyrus_ComputeArea" 
[19] "R_lingual_gyrus_Volume"       "L_fusiform_gyrus_ComputeArea"
[21] "L_fusiform_gyrus_Volume"      "R_fusiform_gyrus_ComputeArea"
[23] "R_fusiform_gyrus_Volume"      "Sex"                         
[25] "Weight"                       "Age"                         
[27] "Dx"                           "chr12_rs34637584_GT"         
[29] "chr17_rs11868035_GT"          "UPDRS_part_I"                
[31] "UPDRS_part_II"                "UPDRS_part_III"              
[33] "Time"                        


______________________________________________________________________

[1] 1128   33


______________________________________________________________________


  0   6  12  18 
282 282 282 282 


______________________________________________________________________
```

### 10th Step

We selected only seven columns from the original dataset:

``` r
joda <- function(){
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
} ;joda()

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)


pd_small <- pd[, c(
  "Cases",
  "Time",
  "UPDRS_part_I",
  "UPDRS_part_II",
  "UPDRS_part_III",
  "Weight",
  "Age"
)]

head(pd_small) ;joda()

```

OUTPUT:
```
______________________________________________________________________

  Cases Time UPDRS_part_I UPDRS_part_II UPDRS_part_III Weight Age
1     2    0            1            12              1     84  67
2     2    6            1            12              1     84  67
3     2   12            1            12              1     84  67
4     2   18            1            12              1     84  67
5     3    0            0            19             22     97  39
6     3    6            0            19             22     97  39


______________________________________________________________________

```

### 11th Step

```r
# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)

pd_small <- pd[, c(
  "Cases",
  "Time",
  "UPDRS_part_I",
  "UPDRS_part_II",
  "UPDRS_part_III",
  "Weight",
  "Age"
)]

pd_wide <- reshape(
  pd_small,
  idvar = "Cases",
  timevar = "Time",
  direction = "wide"
)

head(pd_wide)
```

OUTPUT:
```
   Cases UPDRS_part_I.0 UPDRS_part_II.0 UPDRS_part_III.0 Weight.0 Age.0
1      2              1              12                1       84    67
5      3              0              19               22       97    39
9      6              1              15               19       96    54
13     7              1              17               29       79    53
17     8              1              13               11       79    46
21    10              0               2               16       71    56
   UPDRS_part_I.6 UPDRS_part_II.6 UPDRS_part_III.6 Weight.6 Age.6
1               1              12                1       84    67
5               0              19               22       97    39
9               1              15               19       96    54
13              1              17               29       79    53
17              1              13               11       79    46
21              0               2               16       71    56
   UPDRS_part_I.12 UPDRS_part_II.12 UPDRS_part_III.12 Weight.12 Age.12
1                1               12                 1        84     67
5                0               19                22        97     39
9                1               15                19        96     54
13               1               17                29        79     53
17               1               13                11        79     46
21               0                2                16        71     56
   UPDRS_part_I.18 UPDRS_part_II.18 UPDRS_part_III.18 Weight.18 Age.18
1                1               12                 1        84     67
5                0               19                22        97     39
9                1               15                19        96     54
13               1               17                29        79     53
17               1               13                11        79     46
21               0                2                16        71     56
```

- `idvar`: Specifies the identifier for each patient.
- `timevar`: Specifies the column used to distinguish time points.
- `direction = "wide"`: Performs the conversion from "long" to "wide" format.


### 12th Step

```r
joda <- function(){
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
} ;joda()

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)

pd_small <- pd[, c(
  "Cases",
  "Time",
  "UPDRS_part_I",
  "UPDRS_part_II",
  "UPDRS_part_III",
  "Weight",
  "Age"
)]

pd_wide <- reshape(
  pd_small,
  idvar = "Cases",
  timevar = "Time",
  direction = "wide"
)


# Check dimensions
dim(pd_small) ;joda()
dim(pd_wide) ;joda()

# Check number of patients
length(unique(pd$Cases)) ;joda()

# Check missing values
sum(is.na(pd_wide)) ;joda()


```

OUTPUT:
```
______________________________________________________________________

[1] 1128    7


______________________________________________________________________

[1] 282  21


______________________________________________________________________

[1] 282


______________________________________________________________________

[1] 0


______________________________________________________________________

```

### 13th Step

```r
joda <- function(){
    cat("\n\n")
    for (i in 1:70) {
        cat("_")
    }
    cat("\n\n")
} ;joda()

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv", header = TRUE)

pd_small <- pd[, c(
  "Cases",
  "Time",
  "UPDRS_part_I",
  "UPDRS_part_II",
  "UPDRS_part_III",
  "Weight",
  "Age"
)]

pd_wide <- reshape(
  pd_small,
  idvar = "Cases",
  timevar = "Time",
  direction = "wide"
)


write.csv(
  pd_wide,
  "SOCR_PD_Wide.csv",
  # Never mind the row numbers.
  row.names = FALSE
)

```


### 14th Step

I need to consolidate all the code for exercise 2.24.2 and then save it. The code should be structured so that the outputs are separated using `joda()`, with each section including an explanation of what is being printed.
Artificial intelligence did this for me. YES.

## 2.24.3
**Data Frames**
Create a Data Frame of the SOCR Parkinson’s Disease data and compute a summary
of three features you select.

**DONE**

include("Exercise_2_24_3.R")

## 2.24.4
**Data Stratification**
Using the same SOCR Parkinson’s Disease data:
    ‍‍`2.24.4_1` Extract the first 10 subjects
    `2.24.4_2` Find the cases for which L_caudate_ComputeArea < 600
    `2.24.4_3` Sort the subjects based on L_caudate_Volume
    `2.24.4_4` Gernerate frequency and probability tables for Gender and Age
    `2.24.4_5` Compute the mean Age and the correlation between Age and Weight
    `2.24.4_6` Plot the histogram and density for R_fusiform_gyrus_Volume
    `2.24.4_7` Create a scatterplot of L_fusiform_gyrus_Volume vs. R_fusiform_gyrus_Volume
Note: You don’t have to apply these data filters sequentially, but this can also be
done for deeper stratification.


**DONE**

After a lot of effort, Exercise 2.24.4 is finally done. I wonder if the professors actually attach any importance to all these exercises and the various projects we submit, or if they only look at the final exam papers.

### 2.24.4_1
**DONE**

include("Exercise_2_24_4_1.R")

### 2.24.4_2

In other words, we need to identify patients from the Parkinson’s dataset whose left caudate nucleus area is less than 600.


- `Cases` is the identifier for each patient.
- `L_caudate_ComputeArea` is the surface area of ​​the left caudate nucleus in the brain.

We want to select only those patients who satisfy the following condition:

\\[ L\\\_caudate\\\_ComputeArea < 600 \\]

**DONE**


include("Exercise_2_24_4_2.R")


### 2.24.4_3

In other words, we must sort the subjects based on the volume of the left caudate nucleus in the brain.

**DONE**

include("Exercise_2_24_4_3.R")

### 2.24.4_4

- Frequency Table: Shows how many times each value is repeated in the data.
- Probability Table: Shows the proportion of each value relative to the total number of observations.

**DONE**

include("Exercise_2_24_4_4.R")

The code has become so long that I created a `step()` function to break it down further.

## 2.24.4_5

**DONE**

include("Exercise_2_24_4_5.R")

The professor says that these exercises are simple, but for each one, artificial intelligence generates a significant amount of code—and it keeps insisting that one shouldn't just stop there, but rather do a few additional things as well.

I have little time, and I have to get all of this done.

### 2.24.4_6

A histogram shows how the values ​​of a variable are distributed and how many observations fall within each interval.

A density plot shows the general shape of the data distribution as a smooth curve.

R_fusiform_gyrus_Volume: This variable represents the volume of the fusiform gyrus in the right hemisphere of the brain.

A density plot displays the concentration of data with respect to a specific variable.
Density is defined as the number of observations within an interval, divided by the product of the interval width and the total number of observations.
In R, however, a different formula is used to produce a smoother density curve; this is known as KDE, or Kernel Density Estimation.

```r

# ==========================================
# Exercise 2.24.4_6
# Histogram and Density Plot
# ==========================================

# Load the dataset
pd <- read.csv("SOCR_PD_BiomedBigMetadata.csv",
               header = TRUE)

# Select the variable
x <- pd$R_fusiform_gyrus_Volume

# Check the variable
summary(x)

# Check missing values
sum(is.na(x))

# ==========================================
# Histogram
# ==========================================

hist(
  x,
  main = "Histogram of Right Fusiform Gyrus Volume",
  xlab = "Right Fusiform Gyrus Volume",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

# ==========================================
# Density Plot
# ==========================================

plot(
  density(x, na.rm = TRUE),
  main = "Density Plot of Right Fusiform Gyrus Volume",
  xlab = "Right Fusiform Gyrus Volume",
  ylab = "Density",
  col = "blue",
  lwd = 2
)


# ==========================================

hist(
  x[!is.na(x)],
  main = "Histogram of Right Fusiform Gyrus Volume",
  xlab = "Right Fusiform Gyrus Volume",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

```
include("Exercise_2_24_4_6.R")

**DONE**

### 2.24.4_7

**DONE**

#### What does `pch = 19` mean? What does it do?

The term `pch` stands for "Plotting Character"—that is, the symbol used to represent each observation on a plot.

In the `plot()` function, it determines the shape used to display each data point.
Therefore, in our exercise, using `pch = 19` results in the points on the plot appearing as solid, filled-in shapes.

#### What is `use = "complete.obs"`, and what does it do?

This parameter is used with the `cor()` function.

Sometimes, datasets contain cells with missing values. In R, these missing values ​​are represented as `NA`.

`complete.obs` means the following:

Only include observations that have valid (non-missing) values ​​for both variables, X and Y, when calculating the correlation.

Consequently, in the example above, any observation where the value for Y is `NA` will be excluded.

If there are no missing values ​​in either variable, using `complete.obs` will have no effect on the result.

#### Code

include("Exercise_2_24_4_7.R")

Each point in the scatter plot corresponds to an observation. We have displayed them in different colors based on the patient's gender.

## 2.24.5

**Simulation**
    A.Normal and Cauchy Distributions
      `A.1` Generate 1,000 standard normal variables
      `A.2` Generate 1,200 Cauchy distributed random variables 
      `A.3` Generate a quantile-quantile (Q-Q) probability plot of the two samples.
    B.Student's t Distribution
      `B.1` Repeat this with 1,500 student t distributed random variables with df=20
      `B.2` Generate a quantile-quantile (Q-Q) probability plot.

### A.1
The standard normal distribution is a normal distribution with two defining characteristics:
    - The mean is zero.
    - The standard deviation is one.
    Mathematically:
    \\[ X \sim N(0,1) \\]
    
**DONE**

include("Exercise_2_24_5_A.1.R")

#### What is `xlab = "Values"`? What is it short for, and what does it do?

- **xlab** stands for **X Label**.
- It refers to the label for the horizontal axis of a plot.
- The term `"Values"` is the label displayed below the horizontal axis.

In our exercise, this axis represents the values ​​of random variables.
What is `ylab = "Frequency"`? What is it short for, and what does it do?

- **ylab** stands for **Y Label**.
- It refers to the label for the vertical axis of a plot.
- The term `"Frequency"` indicates how often something occurs.

In a histogram, the vertical axis shows the number of observations that fall into each interval.

#### What is `col = "lightblue"`? What is it short for, and what does it do?

- **col** stands for **Color**.
- It is used to specify the color of the interior of the histogram bars.
- `"lightblue"` means light blue.

For example, you could also try these colors:

```
col = "red"
col = "green"
col = "yellow"
col = "pink"
col = "lightgreen"
```

#### What is `border = "black"`? What is it short for, and what does it do?

- **border** refers to the outline or edge.
- It is used to specify the color of the lines surrounding the histogram bars.
- `"black"` means black.

For example:

```
border = "red"
```

This makes the lines around the bars red.




### A.2

I came to regret writing everything inside the code.

The Cauchy distribution bears some resemblance to the normal distribution, but it differs in significant ways:
    - It has a tall peak at the center.
    - Its tails are heavier than those of the normal distribution.
    - The probability of observing values ​​very far from the center is higher.
    - Its theoretical mean and variance are undefined.
    
In the R programming language, there is a function called `rcauchy()` used to generate random variables from a Cauchy distribution.
Function syntax:
```r
rcauchy(n, location, scale)
```

Parameter definitions:
    - `n`: The number of random variables to generate.
    - `location`: The location parameter; typically zero for a standard Cauchy distribution.
    - `scale`: The scale parameter; typically one for a standard Cauchy distribution.
    

    
**DONE**

include("Exercise_2_24_5_A.2.R")

### A.3


Q-Q stands for Quantile-Quantile.

This plot compares two datasets in terms of their statistical distributions.

The core idea is as follows:
    - If the points lie approximately along a straight line, the two distributions are very similar.
    - If the points deviate from the straight line, there are differences between the distributions.
    - If the points deviate significantly from the line at the ends of the plot, it may indicate differences in the tails of the distributions.
In our exercise, we expect to observe differences in the tails between the Normal and Cauchy distributions.

**DONE**


include("Exercise_2_24_5_A.3.R")

### B.1

What is df? The term "df" stands for "Degrees of Freedom."

**DONE**

include("Exercise_2_24_5_B.1.R")

### B.2

**DONE**

I no longer want to see an exercise that is itself composed of several exercises.

include("Exercise_2_24_5_B.2.R")


## 2.24.6
**Programming**
Generate a function that computes the arithmetic average and compare it against the
mean() function using the simulation data you generated in the last question.

**DONE**

include("Exercise_2_24_6.R")

I just took a look ahead at the upcoming exercises and realized there’s a whole world of them. Each exercise actually contains several other exercises within it.

## Chapter 3

## 3.17.1
**Import, Plot, Summarize and Save Data**
Load the following two datasets, generate summary statistics for all variables, plot some of the features (e.g., histograms, box plots, density plots, etc.), and save the data locally as CSV files:
    ALS case-study data, ‍`https://umich.instructure.com/courses/38100/files/folder/ Case_Studies/15_ALS_CaseStudy.`
    SOCR Knee Pain Data, `http://wiki.socr.umich.edu/index.php/SOCR_Data_KneePainData_041409.`

### Roadmap
    A: ALS case-study data
      `A.1` Load it
      `A.2` Generate summery statistics for all variables
      `A.3` plot some of the features
      `A.4` save the data locally as CSV files
   B: SOCR Knee Pain Data
      `B.1` Load it
      `B.2` Generate summery statistics for all variables
      `B.3` plot some of the features
      `B.4` save the data locally as CSV files

#### A.1

Based on my past experiences, I’ve decided not to load the dataset using `read_html()`; instead, I’ll download it and use `read.csv()`. This is almost certainly going to be an absolute nightmare. But I have no choice.

I am encountering many problems while trying to download this dataset.; one of them is:
```
Not Authorized
You are not authorized to access this site because you are located in a country subject to U.S. trade restrictions.
```
Another of them is this:
```
People from Iran, Colombia, North Korea, and China are not permitted to use it.
```
And another one is this:
```
Not Acceptable

An appropriate representation of the requested resource could not be found on this server.
Apache Server at umich.instructure.com Port 80
```
That was Brutual and Strange.

But finally, after a great deal of effort, I managed to download these:
    *15_ALS_CaseStudy_Docs.docx*
    *ALS_PROACT_DataDictionary.pdf*
    *ALS_TestingData_78.csv*
    *ALS_TrainingData_2223.csv*
    
Now it is time to load it by Useing this:
```r

our_dataset <- read.csv("ALS_TrainingData_2223.csv", header=TRUE)

str(our_dataset)

```
These two lines of code are too small for me to store them separately. So, they can just stay here.

**DONE**

#### B.1
I don't want to do the tasks in order.

The Actual Link is this:
`https://wiki.socr.umich.edu/index.php/SOCR_Data_KneePainData_041409`

I cannot remeber the correct link of the `A.1`.

I saved page as `SOCR Data KneePainData 041409 - SOCR.html` by using "Save page as html" option.

I make copy of `SOCR Data KneePainData 041409 - SOCR.html` and named it `Shrinkate2.html.txt` i want to do the exact thing that i done with `SOCR_PD_BiomedBigMetadata.csv` before (long time ago).

As you can see. my English is very awful btw.

I removed lines before line 91. the whole `Shrinkate2.html.txt` was 43688 Lines. Now it is 43599 Lines.

I removed lines after lin 43341. now `Shrinkate2.html.txt` has 43341 lines.

I removed lines from 104 to 43240 and replaced it with `*******************************`. now `Shrinkate2.html.txt` has only 205 lines.

```
THE NEXT DAY
```

It is time to send `Shrinkate2.html.txt` to a LLM to write me a code to transfer `SOCR Data KneePainData 041409 - SOCR.html` into `SOCR Data KneePainData 041409 - SOCR.csv`

My Tokens with chatgpt.com has been over. But me restrictions with Deepseek has been over to. So Deepseek cooked me `html_to_csv_2.sh` wich translated `SOCR Data KneePainData 041409 - SOCR.html` into `SOCR Data KneePainData 041409 - SOCR.csv`. From deep of my heart, Thank you Liang Wenfeng.

Now it is Time to test this code:
```r

our_dataset <- read.csv("SOCR_Data_KneePainData_041409.csv", header=TRUE)

str(our_dataset)

```

everything about `SOCR_Data_KneePainData_041409.csv` is correct.

### A.2

include("Exercise_3_17_1_A.2.R")

**DONE**


```r
for (i in 1:ncol(als)) {
  
  col_name <- names(als)[i]
  col_data <- als[[i]]
  
  # if the column is NOT numeric, print its frequency table
  if (!is.numeric(col_data)) {
    cat("\n=====", col_name, "=====\n")
    print(table(col_data, useNA = "ifany"))
  }
}

```
#### Explaning the code above:

##### Line 1: `for (i in 1:ncol(als)) {`

**`ncol(als)`** = The number of columns in the dataset. If the dataset has 101 columns, `ncol(als)` becomes 101.

**`1:ncol(als)`** = Creates a numeric sequence: `1, 2, 3, ..., 101`. (The `:` symbol means "up to" or "through".)

**`for (i in ...)`** = Creates a loop. In each iteration, the variable `i` takes on one of these numbers: first 1, then 2, then 3, and so on, up to 101.

In short: "For every column number from 1 to the last column, repeat the operations inside the curly braces."

---

##### Line 2: `col_name <- names(als)[i]`

**`names(als)`** = A vector containing the names of all columns—for example, `c("ID", "Age_mean", "Albumin_max", ...)`.

**`[i]`** = The i-th element of that vector. If `i = 2`, then `names(als)[2]` becomes `"Age_mean"`.

**`<-`** = Assignment. This stores the name in the variable `col_name`.

In short: "Assign the name of the i-th column to `col_name`."

---

##### Line 3: `col_data <- als[[i]]`

**`als[[i]]`** = The i-th column itself, represented as a vector. Note the use of double square brackets `[[ ]]` rather than single ones. While `als[i]` would return a single-column data frame, `als[[i]]` returns a simple vector—a format better suited for functions like `is.numeric` and `table`. Summary: "Store the data from the i-th column in `col_data`."

---

##### Line 4: `if (!is.numeric(col_data)) {`

**`is.numeric(col_data)`** = Returns `TRUE` if the column is numeric, and `FALSE` otherwise.

**`!`** = The negation operator (NOT). So, `!is.numeric(col_data)` means: "If the column is **not** numeric."

**`if (...)`** = A conditional statement. If the expression inside the parentheses is `TRUE`, the code within the curly braces is executed; if it is `FALSE`, that block is skipped, and the loop proceeds to the next column.

Summary: "If this column is not numeric, perform these actions."

---

##### Line 5: `cat("\n=====", col_name, "=====\n")`

**`cat()`** = Prints text without quotation marks (unlike `print`, which includes quotes around text).

**`"\n====="`** = An empty line (`\n` stands for "newline") followed by `=====`.

**`col_name`** = The name of the column, which we stored in line 2.

**`"=====\n"`** = Another `=====`, followed by a newline.

Result: Creates a clean, readable header in the output, such as:

```
===== Gender_mean =====
```

Summary: "Print a neat heading for each column to keep the output organized."

---

##### Line 6: `print(table(col_data, useNA = "ifany"))`

**`table(col_data)`** = Creates a frequency table. For example, if the column is "Sex," it counts the number of "Male" and "Female" entries. **`useNA = "ifany"`** = "If an NA (missing value) exists, include it in the table." If there are no NAs, nothing is added.

**`print(...)`** = Displays the result of the `table` in the output. (In the R console, `print` is optional because R displays the result automatically; however, inside loops or functions, you must explicitly include `print` for the output to appear.)

Summary: "Print the frequency table for this column, and include NAs (if any)."

---

##### Line 7: `}`

End of the `if` block.

---

##### Line 8: `}`

End of the `for` block. This means the loop proceeds to the next column.

---

##### Summary of the entire code in one sentence

> "Iterate through all columns of the dataset; if a column is not numeric, print its name as a header, then display its frequency table—including any NAs."


### B.2

With the same method of A.2 is **DONE**

its code actually is `Exercise_3_17_1_A.2.R`

include("Exercise_3_17_1_A.2.R")

### A.3 & B.3

**DONE**

For ALS, I suggest plotting these variables:
Age_mean, ALSFRS_Total_max, ALSFRS_slope, Gender_mean.

For Knee Pain:
x, Y, View.

include("Exercise_3_17_1_A.3_and_B.3.R")

### A.4 & B.4
I did these things right at the start.

**DONE**







