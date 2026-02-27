# Coin tossed 6 times X - number of tails
# P(X = 5) - binomial distribution
dbinom(5, 6, .5)
#P(X>=3)
1-pbinom(2,6,.5)
pbinom(3,6,.5)
#P(2<=X<=4)
pbinom(4,6,.5)-pbinom(1,6,.5)
#graph of X
plot(0:6, dbinom(0:6, 6, 0.5), type = "h")

#task 2:
# 3 cars a week - poisson distribution
# X - number of cars sold in two weeks
# P(X=5)
dpois(5,6)
#P(X>=4)
1-ppois(3,6)
#P(3 ≤ X ≤ 5)
ppois(5,6)-ppois(2,6)
#plot
x <- 0:30
plot(x, dpois(x, 6), type = "h")

#task 3:
#𝑃(𝑋 < 7)
punif(7, min = 4, max = 12)
#𝑃(5 < 𝑋 < 11)
punif(11, min=4, max=12) - punif(5, min=4, max=12)
#𝑃(𝑋 > 10)
punif(12, min=4, max=12) - punif(10, min=4, max=12)
# P(X > x) = 0.6
qunif(0.4, min = 4, max = 12)

#task 4:
#4 per minut - for arrivals poisson distribution
#for time between arrivals is exponential distribution
#T - time between two telephone calls
#T>30 s
1 - pexp(0.5, 4)
#Less than 20secs.
pexp(1/3,4)
#between 40 and 80secs.
pexp(4/3, 4) - pexp(2/3, 4)
#Derive the time t such that the probability that the time between two telephone calls is
#greater than t equals 0.2.
qexp(0.8, 4)
#plot:
t <- seq(0, 3, 0.01)
plot(t, dexp(t, rate = 4), type = "l")

#task 5:
#The height of students X has a normal distribution with expected value 170cm and variance
#144cm2. Let X be the height of a randomly chosen student. Derive
#normal distribution
#P(X > 180)
1 - pnorm(180, 170, 12)
#P(X < 165)
pnorm(165, 170, 12)
#P(155 < X < 190)
pnorm(190, 170, 12) - pnorm(155, 170, 12)
#Height k, such that 10% of students are taller than k.
qnorm(0.9, mean = 170, sd = 12)

#task 6:
#rolled 160 times X - number of times when result is 1
#binomial distribution
#P(X = 27)
dbinom(27, 180, 1/6)
#P(X ≥ 32)
1 - pbinom(31, 180, 1/6)
#P(X < 29)
pbinom(28, 180, 1/6)
#P(25 ≤ X ≤ 33)
pbinom(33, 180, 1/6) - pbinom(24, 180, 1/6)
