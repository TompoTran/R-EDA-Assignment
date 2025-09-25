# plot2.R
Sys.setlocale("LC_TIME", "C")
datafile <- "household_power_consumption.txt"
header <- read.table(datafile, sep=";", header=TRUE, nrows=1)
lines <- grep("^(1|2)/2/2007", readLines(datafile), value = TRUE)
data <- read.table(text = lines, sep=";", header = FALSE, na.strings = "?")
colnames(data) <- names(header)

# tạo biến datetime
data$Datetime <- as.POSIXct(paste(data$Date, data$Time), format="%d/%m/%Y %H:%M:%S")
data$Global_active_power <- as.numeric(as.character(data$Global_active_power))

png("plot2.png", width = 480, height = 480)
plot(data$Datetime, data$Global_active_power, type = "l",
     xlab = "", ylab = "Global Active Power (kilowatts)")
dev.off()
