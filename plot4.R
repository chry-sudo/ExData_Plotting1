## plot4.R
## This script reads the household power consumption data,
## subsets the data for 2007-02-01 and 2007-02-02,
## and creates plot4.png.

data <- read.table("household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)

data_subset <- data[data$Date %in% c("1/2/2007", "2/2/2007"), ]

data_subset$Global_active_power <- as.numeric(data_subset$Global_active_power)
data_subset$Voltage <- as.numeric(data_subset$Voltage)
data_subset$Global_reactive_power <- as.numeric(data_subset$Global_reactive_power)
data_subset$Sub_metering_1 <- as.numeric(data_subset$Sub_metering_1)
data_subset$Sub_metering_2 <- as.numeric(data_subset$Sub_metering_2)
data_subset$Sub_metering_3 <- as.numeric(data_subset$Sub_metering_3)

datetime <- strptime(paste(data_subset$Date, data_subset$Time),
                     format = "%d/%m/%Y %H:%M:%S")

png(filename = "plot4.png", width = 480, height = 480)

par(mfrow = c(2, 2))

plot(datetime,
     data_subset$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power")

plot(datetime,
     data_subset$Voltage,
     type = "l",
     xlab = "datetime",
     ylab = "Voltage")

plot(datetime,
     data_subset$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering")

lines(datetime,
      data_subset$Sub_metering_2,
      col = "red")

lines(datetime,
      data_subset$Sub_metering_3,
      col = "blue")

legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1,
       bty = "n",
       cex = 0.7)

plot(datetime,
     data_subset$Global_reactive_power,
     type = "l",
     xlab = "datetime",
     ylab = "Global_reactive_power")

dev.off()