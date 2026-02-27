#Task 1
#a)
observed <- c(171, 200, 168, 213, 226, 222)
total <- sum(observed)
expected <- rep(total / 6, 6)
expected
#b)
obs <- c(171, 200, 168, 213, 226, 222)
X2 <- sum((obs - expected)^2 / expected)
X2
#c)
df <- 5 # degrees of freedom
pval <- pchisq(X2, df = df, lower.tail = FALSE) # >=
pval # this is not fair die, evidence against fairness
#Do not reject at a significance level of 5% (p>0.05): There is no evidence against 𝐻0.
#We reject at a significance level of 5% (0.01<p<0.05): There is evidence against 𝐻0.
#We reject at a significance level of 1% (0.001<p<0.01): There is strong evidence against 𝐻0.
#We reject at a significance level of 0.1% (p<0.001): There is very strong evidence against 𝐻0.
#e)
chisq.test(observed)
#Task 2
#a)
set.seed(123)
x <- rexp(1000, rate = 1)
#b) i)
ks.test(x, "pnorm", mean = 1, sd = 1) # there is strong evidence to reject it
# ii)
ks.test(x, "pexp", rate = 1) # there is no evidence to reject it
#c)
y <- rgamma(1000, shape = 100, scale = 1)
#d) i)
ks.test(y, "pnorm", mean = 100, sd = 10)
#ii)
ks.test(y, "pgamma", shape = 100, scale = 1)
#Task 3
#a)
data <- read.csv2("/Users/piotranonim/r/list 7/flats.csv")
price_m2 <- data$Price / data$Floorspace
shapiro.test(price_m2)
#b)
floorspace <- data$Floorspace
shapiro.test(floorspace)
#Task 4
#a) b)
price <- data$Price
model <- lm(price ~ floorspace)
summary(model)
plot(floorspace, price,)
abline(model, col = "red")
#c) 
model <- lm(Price ~ Floorspace, data = data)
residuals_model <- resid(model) # difference between the observed value and the value predicted by the model
shapiro.test(residuals_model)
#d)
predict(model, newdata = data.frame(Floorspace = 80))
#Task 4
bacteria <- read.csv2("/Users/piotranonim/r/list 7/bacteria.csv")
plot(bacteria$Time, bacteria$Mass)
#b)
time <- bacteria$Time
mass <- bacteria$Mass
model_log <- lm(log(mass) ~ time)
summary(model_log)
#c)
T <- 15
log_pred <- predict(
  model_log,
  newdata = data.frame(time = T)
)
mass_pred <- exp(log_pred)
mass_pred