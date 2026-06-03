# Getting and Cleaning Data Course Project

## Overview

This repository contains the files for the Getting and Cleaning Data Course Project. The purpose of the project is to demonstrate the ability to collect, clean, transform, and prepare a tidy dataset for later analysis.

## Dataset

The dataset used for this project is the UCI Human Activity Recognition Using Smartphones Dataset.

Original dataset link:

https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

The dataset contains measurements collected from the accelerometers and gyroscopes of Samsung Galaxy S smartphones. The experiment involved 30 volunteers performing six activities.

## Files in This Repository

This repository contains the following required files:

* `run_analysis.R`: The R script used to download, merge, clean, and summarize the dataset.
* `tidy_data.txt`: The final tidy dataset produced by the analysis.
* `CodeBook.md`: A description of the variables, data, and transformations performed.
* `README.md`: An explanation of the project files and how the analysis can be reproduced.

## How the Script Works

The `run_analysis.R` script performs the following steps:

1. Downloads and unzips the original dataset.
2. Reads the activity labels and feature names.
3. Reads the training and test datasets.
4. Merges the training and test datasets into one complete dataset.
5. Extracts only measurements on the mean and standard deviation.
6. Replaces numeric activity labels with descriptive activity names.
7. Renames variables to make them more descriptive.
8. Creates a second independent tidy dataset containing the average of each selected variable for each subject and each activity.
9. Writes the final tidy dataset to `tidy_data.txt`.

## How to Reproduce the Analysis

To reproduce the analysis:

1. Open R or RStudio.
2. Place `run_analysis.R` in your working directory.
3. Run the following command:

```r
source("run_analysis.R")
```

4. The script will download and unzip the dataset if needed.
5. The script will create the final output file:

```text
tidy_data.txt
```

## Final Output

The final tidy dataset contains one row for each subject and activity combination. Since there are 30 subjects and 6 activities, the final dataset contains 180 rows.

Each row contains the average of each selected mean and standard deviation measurement for one subject and one activity.
