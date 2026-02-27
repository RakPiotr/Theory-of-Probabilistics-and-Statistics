# TASK 1
#i)
x1 <- 220
n1 <- 520
x2 <- 165
n2 <- 480
p1_hat <- x1 / n1
p2_hat <- x2 / n2
p_hat <- (x1 + x2) / (n1 + n2)
SE <- sqrt(p_hat * (1 - p_hat) * (1/n1 + 1/n2))
z <- (p1_hat - p2_hat) / SE
p_value <- 2 * (1 - pnorm(abs(z)))
p_value
# ii)
x <- c(220, 165)
n <- c(520, 480)
prop.test(x, n)
#b)
tab <- matrix(
  c(300, 220,   # females: no degree, degree
    315, 165),  # males: no degree, degree
  nrow = 2,
  byrow = TRUE
)
rownames(tab) <- c("Female", "Male")
colnames(tab) <- c("Degree = 0", "Degree = 1")
tab
#c)
chisq.test(tab)
#d)
fisher.test(tab)
#TASK 2
data <- read.csv2("/Users/piotranonim/r/lab6/weight1.csv")
gain <- data$Weight_aft - data$Weight_bef
t.test(gain, mu = 2)
#TASK 3
data$over70 <- ifelse(data$Weight_aft > 70, 1, 0)
tab <- table(data$Sex, data$over70)
colnames(tab) <- c("≤ 70 kg", "> 70 kg")
tab
chisq.test(tab)
#TASK 4
male   <- data$Height[data$Sex == 0]
female <- data$Height[data$Sex == 1]
t.test(male, female, mu = 5, alternative = "two.sided")
#TASK 5
gain_bin <- ifelse(gain > 0, 1, 0)
x <- sum(gain_bin)
n <- length(gain_bin)
prop.test(x, n, p = 0.8)
#TASK 6
data$gain <- data$Weight_aft - data$Weight_bef
gain_male <- data$gain[data$Sex == 0]
t.test(gain_male, mu = 4)