## plot1.R
## This script reads the household power consumption data,
## subsets the data for 2007-02-01 and 2007-02-02,
## and creates plot1.png.

data <- read.table("household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)

data_subset <- data[data$Date %in% c("1/2/2007", "2/2/2007"), ]

data_subset$Global_active_power <- as.numeric(data_subset$Global_active_power)

png(filename = "plot1.png", width = 480, height = 480)

hist(data_subset$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")

dev.off()