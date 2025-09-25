# plot3.R
Sys.setlocale("LC_TIME", "C")
datafile <- "household_power_consumption.txt"
header <- read.table(datafile, sep=";", header=TRUE, nrows=1)
lines <- grep("^(1|2)/2/2007", readLines(datafile), value = TRUE)
data <- read.table(text = lines, sep=";", header = FALSE, na.strings = "?")
colnames(data) <- names(header)

data$Datetime <- as.POSIXct(paste(data$Date, data$Time), format="%d/%m/%Y %H:%M:%S")
data$Sub_metering_1 <- as.numeric(as.character(data$Sub_metering_1))
data$Sub_metering_2 <- as.numeric(as.character(data$Sub_metering_2))
data$Sub_metering_3 <- as.numeric(as.character(data$Sub_metering_3))

png("plot3.png", width = 480, height = 480)
plot(data$Datetime, data$Sub_metering_1, type = "l",
     xlab = "", ylab = "Energy sub metering")
lines(data$Datetime, data$Sub_metering_2, col = "red")
lines(data$Datetime, data$Sub_metering_3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       lty = 1, col = c("black", "red", "blue"))
dev.off()
