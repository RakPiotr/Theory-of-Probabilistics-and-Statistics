weight_data <- read.csv2("/Users/piotranonim/r/lab2/weight1.csv")
weight_data
#b)
head(weight_data, 5)
#c)
str(weight_data)
#d)
mean_height <- mean(weight_data$Height)
mean_weight_bef <- mean(weight_data$Weight_bef)
mean_height
mean_weight_bef
#e)
height <- weight_data$Height / 100
weight_data$BMI <- weight_data$Weight_bef / (height^2)
weight_data
#f)
over25 <- subset(weight_data, BMI > 25)
head(over25)
#g)
male_students <- subset(weight_data, Sex == 0)
head(male_students)