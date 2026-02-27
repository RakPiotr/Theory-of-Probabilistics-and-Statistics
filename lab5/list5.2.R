#task 2
data <- read.csv2("/Users/piotranonim/r/list 5/weight1.csv")

t.test(data$Height, mu = 170)

# task 3
t.test(data$Height, conf.level = 0.90)

# task 4
female <- data$Height[data$Sex == 1]
t.test(female, mu = 160)

# task 5
t.test(female, conf.level = 0.98)

# task 6
male <- data$Height[data$Sex == 0]
prop.test(sum(male > 180), length(male), p = 0.25)

# task 7
prop.test(sum(male > 180), length(male), conf.level = 0.96)