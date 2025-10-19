
R version 4.5.1 (2025-06-13) -- "Great Square Root"
Copyright (C) 2025 The R Foundation for Statistical Computing
Platform: aarch64-apple-darwin20

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

  Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

[R.app GUI 1.82 (8536) aarch64-apple-darwin20]

[Workspace restored from /Users/diegonarvaez/.RData]
[History restored from /Users/diegonarvaez/.Rapp.history]

> # ==========================================================
> # Assignment 8 - Read, Group, Filter, and Export Data in R
> # Author: Diego Narvaez
> # ==========================================================
> 
> # Step 1: Import the dataset (select file manually)
> # When prompted, choose "Assignment 6 Dataset.txt"
> student6 <- read.table(file.choose(),
+                        header = TRUE,
+                        sep = ",",
+                        stringsAsFactors = FALSE)
> 
> # Confirm the dataset loaded correctly
> print("Column names:")
[1] "Column names:"
> print(names(student6))
[1] "Name"  "Age"   "Sex"   "Grade"
> print("Preview of dataset:")
[1] "Preview of dataset:"
> print(head(student6))
     Name Age    Sex Grade
1    Raul  25   Male    80
2  Booker  18   Male    83
3   Lauri  21 Female    90
4  Leonie  21 Female    91
5 Sherlyn  22 Female    85
6 Mikaela  20 Female    69
> 
> # Step 2: Load the plyr package
> if (!require(plyr)) install.packages("plyr")
Loading required package: plyr
> library(plyr)
> 
> # Step 3: Compute the mean of Grade grouped by Sex
> gender_mean <- ddply(
+   student6,
+   "Sex",
+   summarise,
+   GradeAverage = mean(Grade, na.rm = TRUE)
+ )
> 
> # Display the result
> print("Average Grade by Sex:")
[1] "Average Grade by Sex:"
> print(gender_mean)
     Sex GradeAverage
1 Female      86.9375
2   Male      80.2500
> 
> # Step 4: Write the grouped means to a text file
> write.table(
+   gender_mean,
+   file = "gender_mean.txt",
+   sep  = "\t",
+   row.names = FALSE
+ )
> 
> # Step 5: Filter names that contain "i" or "I"
> i_students <- subset(
+   student6,
+   grepl("i", Name, ignore.case = TRUE)
+ )
> 
> # Step 6: Export only the names of filtered students
> write.csv(
+   i_students$Name,
+   file      = "i_students.csv",
+   row.names = FALSE,
+   quote     = FALSE
+ )
> 
> # Step 7: Export the full filtered dataset (all columns)
> write.csv(
+   i_students,
+   file      = "i_students_full.csv",
+   row.names = FALSE
+ )
> 
> # Step 8: Confirm that the files exist
> print("Files created in working directory:")
[1] "Files created in working directory:"
> print(list.files(pattern = "gender_mean|i_students"))
[1] "gender_mean.txt"     "i_students_full.csv" "i_students.csv"     
> 
> 