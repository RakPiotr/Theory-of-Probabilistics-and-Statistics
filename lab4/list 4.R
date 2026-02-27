#task1
#a)
x <- runif(5000, 0, 1)
#b)
y <- rnorm(3000, 100, 15)
#c)
hist(x)
plot(density(x))
hist(y)
plot(density(y))

#task 2
#a) i)
u <- runif(600, 0, 1)
rolls <- floor(6 * u) + 1
table(rolls)
# ii)
mean(rolls)
var(rolls)
# iii)
table(rolls)
# iv)
as.data.frame(table(rolls))
var(as.data.frame(table(rolls))$Freq)
#b)
sample(1:6, size = 600, replace = TRUE)

#task 3
values <- 0:3
probs  <- c(0.15, 0.25, 0.50, 0.10)
x <- sample(values, size = 1000, replace = TRUE, prob = probs)
hist(x)

#task 4
# i)
n <- 100
x <- array(0,n)
for(i in 1:n) {
  y <- runif(10)
  x[i]<-length(which (y<0.3))
}
x
hist(x)
bin <- rbinom(100,10,0.3)
hist(bin)
# ii)
n<-50
x<-array(1,n)
for(i in 1:n){
  while(runif(1)>0.4){
    x[i]=x[i]+1
  }
}
x
x <- rgeom(50, 0.4) + 1
hist(x)

#task 5
# a) i)
x <- 2 * sqrt(runif(1000)) 
hist(x)
#ii)
x <- 2 * sqrt(runif(200)) 
hist(x)
# b)
generate_g <- function(n) {
  x <- numeric(0) #empty vector
  
  while (length(x) < n) {
    y <- runif(1, 0, 2)
    u <- runif(1, 0, 1)
    
    if (u <= 0.5 * y) {
      x <- c(x, y)
    }
  }
  return(x)
}
hist(generate_g(200))