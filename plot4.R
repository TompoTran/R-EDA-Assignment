# plot4.R
Sys.setlocale("LC_TIME", "C")
datafile <- "household_power_consumption.txt"
header <- read.table(datafile, sep=";", header=TRUE, nrows=1)
lines <- grep("^(1|2)/2/2007", readLines(datafile), value = TRUE)
data <- read.table(text = lines, sep=";", header = FALSE, na.strings = "?")
colnames(data) <- names(header)

data$Datetime <- as.POSIXct(paste(data$Date, data$Time), format="%d/%m/%Y %H:%M:%S")
data$Global_active_power   <- as.numeric(as.character(data$Global_active_power))
data$Voltage               <- as.numeric(as.character(data$Voltage))
data$Sub_metering_1        <- as.numeric(as.character(data$Sub_metering_1))
data$Sub_metering_2        <- as.numeric(as.character(data$Sub_metering_2))
data$Sub_metering_3        <- as.numeric(as.character(data$Sub_metering_3))
data$Global_reactive_power <- as.numeric(as.character(data$Global_reactive_power))

png("plot4.png", width = 480, height = 480)
par(mfrow = c(2,2))

# Top-left
plot(data$Datetime, data$Global_active_power, type = "l",
     xlab = "", ylab = "Global Active Power")

# Top-right
plot(data$Datetime, data$Voltage, type = "l",
     xlab = "datetime", ylab = "Voltage")

# Bottom-left
plot(data$Datetime, data$Sub_metering_1, type = "l",
     xlab = "", ylab = "Energy sub metering")
lines(data$Datetime, data$Sub_metering_2, col = "red")
lines(data$Datetime, data$Sub_metering_3, col = "blue")
legend("topright", bty = "n",
       legend = c("Sub_metering_1","Sub_metering_2","Sub_metering_3"),
       lty = 1, col = c("black","red","blue"))

# Bottom-right
plot(data$Datetime, data$Global_reactive_power, type = "l",
     xlab = "datetime", ylab = "Global_reactive_power")

dev.off()
