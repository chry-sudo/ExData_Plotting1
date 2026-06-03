# CodeBook

## Project Description

This project uses the UCI Human Activity Recognition Using Smartphones Dataset. The purpose of the project is to merge the training and test datasets, extract only measurements on the mean and standard deviation, apply descriptive activity names, label the variables clearly, and create a second tidy dataset containing the average of each selected variable for each subject and each activity.

## Source Data

The original dataset was obtained from the Coursera Getting and Cleaning Data course project link:

https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

The data were originally collected from accelerometers and gyroscopes from Samsung Galaxy S smartphones. The experiment included 30 volunteers performing six activities while wearing the smartphone.

## Files Used

The analysis used the following files from the original dataset:

* `activity_labels.txt`: Contains activity ID numbers and descriptive activity names.
* `features.txt`: Contains the names of all measurement variables.
* `train/X_train.txt`: Training measurement data.
* `train/y_train.txt`: Training activity labels.
* `train/subject_train.txt`: Training subject identifiers.
* `test/X_test.txt`: Test measurement data.
* `test/y_test.txt`: Test activity labels.
* `test/subject_test.txt`: Test subject identifiers.

## Transformations Performed

The `run_analysis.R` script performs the following steps:

1. Downloads and unzips the original dataset.
2. Reads the activity labels and feature names.
3. Reads the training data.
4. Reads the test data.
5. Merges the training and test datasets.
6. Assigns descriptive variable names using the `features.txt` file.
7. Combines subject, activity, and measurement data into one dataset.
8. Extracts only measurements containing `mean()` and `std()`.
9. Replaces numeric activity codes with descriptive activity names.
10. Cleans variable names by removing parentheses, replacing hyphens with underscores, and expanding abbreviated terms.
11. Creates a second independent tidy dataset containing the average of each selected variable for each subject and each activity.
12. Writes the final tidy dataset to `tidy_data.txt`.

## Variables in the Final Tidy Dataset

The final tidy dataset contains the following types of variables:

* `subject`: Identifier for each participant. Values range from 1 to 30.
* `activity`: Descriptive activity name.
* Measurement variables: Average values of selected mean and standard deviation measurements from the original dataset.

The activity values are:

* `WALKING`
* `WALKING_UPSTAIRS`
* `WALKING_DOWNSTAIRS`
* `SITTING`
* `STANDING`
* `LAYING`

## Measurement Variables

The measurement variables in the final tidy dataset are derived from the original mean and standard deviation variables. The selected variables include measurements related to body acceleration, gravity acceleration, body gyroscope signals, jerk signals, and magnitude measurements.

The variable names were made more descriptive by applying the following changes:

* `t` at the beginning of a variable name was changed to `time_`.
* `f` at the beginning of a variable name was changed to `frequency_`.
* `Acc` was changed to `Accelerometer`.
* `Gyro` was changed to `Gyroscope`.
* `Mag` was changed to `Magnitude`.
* Parentheses were removed.
* Hyphens were replaced with underscores.

## Units

The original dataset features were normalized and bounded within the range [-1, 1]. The final tidy dataset contains averages of those normalized measurements for each subject and activity.

## Output File

The final output file is:

`tidy_data.txt`

This file contains one row for each subject and activity combination. Since there are 30 subjects and 6 activities, the final tidy dataset contains 180 rows.
