# plot1.R
Sys.setlocale("LC_TIME", "C")  # để nhãn ngày giờ bằng tiếng Anh như ví dụ

datafile <- "household_power_consumption.txt"

# đọc header
header <- read.table(datafile, sep=";", header=TRUE, nrows=1)
# lọc các dòng 1/2/2007 và 2/2/2007
lines <- grep("^(1|2)/2/2007", readLines(datafile), value = TRUE)
data <- read.table(text = lines, sep=";", header = FALSE, na.strings = "?")
colnames(data) <- names(header)

# chuyển cột Global_active_power sang numeric (đã được xử lý bởi na.strings)
data$Global_active_power <- as.numeric(as.character(data$Global_active_power))

# vẽ vào PNG
png("plot1.png", width = 480, height = 480)
hist(data$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)",
     ylab = "Frequency")
dev.off()
