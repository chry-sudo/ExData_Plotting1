## run_analysis.R
## Getting and Cleaning Data Course Project

## Download and unzip the dataset

file_url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"

if (!file.exists(zip_file)) {
  download.file(file_url, zip_file, method = "auto")
}

if (!dir.exists("UCI HAR Dataset")) {
  unzip(zip_file)
}

## Read activity labels and feature names

activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt",
                              stringsAsFactors = FALSE)

features <- read.table("UCI HAR Dataset/features.txt",
                       stringsAsFactors = FALSE)

## Read training data

subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")

## Read test data

subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")

## Merge training and test datasets

subject_data <- rbind(subject_train, subject_test)
x_data <- rbind(x_train, x_test)
y_data <- rbind(y_train, y_test)

## Add descriptive column names

names(subject_data) <- "subject"
names(y_data) <- "activity"
names(x_data) <- features[, 2]

## Combine subject, activity, and measurement data

merged_data <- cbind(subject_data, y_data, x_data)

## Extract only mean and standard deviation measurements

mean_std_columns <- grep("mean\\(\\)|std\\(\\)", names(merged_data))

selected_data <- merged_data[, c(1, 2, mean_std_columns)]

## Use descriptive activity names

selected_data$activity <- activity_labels[selected_data$activity, 2]

## Clean variable names

names(selected_data) <- gsub("\\(\\)", "", names(selected_data))
names(selected_data) <- gsub("-", "_", names(selected_data))
names(selected_data) <- gsub("^t", "time_", names(selected_data))
names(selected_data) <- gsub("^f", "frequency_", names(selected_data))
names(selected_data) <- gsub("Acc", "Accelerometer", names(selected_data))
names(selected_data) <- gsub("Gyro", "Gyroscope", names(selected_data))
names(selected_data) <- gsub("Mag", "Magnitude", names(selected_data))
names(selected_data) <- gsub("BodyBody", "Body", names(selected_data))

## Create second independent tidy dataset

tidy_data <- aggregate(. ~ subject + activity,
                       data = selected_data,
                       mean)

## Write tidy dataset to file

write.table(tidy_data,
            file = "tidy_data.txt",
            row.names = FALSE)

## Confirm output

dim(tidy_data)
head(tidy_data)