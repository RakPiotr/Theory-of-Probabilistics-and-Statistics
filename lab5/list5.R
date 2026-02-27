# Task 1
# mean value 109
# 100 students
# variance 225
# 30 / 100 has IQ above 115

# a) hypothesys, that 35% of students have an IQ above 115IQ
# Data
n  <- 100
x  <- 30
p0 <- 0.35

phat <- x / n # 0.30 - hypothesis

# observed - expected / standart deviation
# Z statistic
z <- abs(phat - p0) / sqrt(p0 * (1 - p0) / n)

# critical value
pval <- 2*(1-pnorm(z))
pval > 0.05

prop.test(x, n, p0)

# b)
x <- 30
n <- 100
phat <- x/n

z <- qnorm(0.995)
se <- sqrt(phat*(1-phat)/n)

ci <- phat + c(-1, 1)*z*se
ci

prop.test(x,n,phat,conf.level = 0.99)

# c)
xbar <- 109
s <- 15
n <- 100

z <- qnorm(0.95)
se <- s / sqrt(n)

ci <- xbar + c(-1, 1) * z * se
ci

# d)
xbar <- 109
s <- 15
n <- 100

tcrit <- qt(0.95, df = n - 1)
se <- s / sqrt(n)

ci <- xbar + c(-1, 1) * tcrit * se
ci

# e)
# i)
n <- 100
xbar <- 109
s <- 15
mu0 <- 115

se <- s/sqrt(n)
z <- (xbar - mu0)/se
p_z <- 2*pnorm(-abs(z))

z
p_z

# ii)
df <- n - 1
t <- (xbar - mu0)/se
p_t <- 2*pt(-abs(t), df=df)

t
p_t