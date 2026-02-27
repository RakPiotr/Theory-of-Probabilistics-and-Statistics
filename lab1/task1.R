# i)
a <- c(1, 4, 6, 13, -10, 8)
b <- seq(1, 101, by = 2)
c <- rep(c(4, 7, 9), each = 3)
d <- c("is", "this", "a", "vector", NA_character_)
e <- c("is", "this", "a", "vector", "NA")
f <- rep(c(4, 7, 9), times = 8)
a
b
c
d
e
f
# ii)
length(a)
typeof(a)
min(a)
max(a)
sum(a)

length(b)
typeof(b)
min(b)
max(b)
sum(b)

length(c)
typeof(c)
min(c)
max(c)
sum(c)

length(d)
typeof(d)
min(d)
max(d)
sum(d) #no numerical values - error

length(e)
typeof(e)
min(e)
max(e)
sum(e) #no numerical values - error

length(f)
typeof(f)
min(f)
max(f)
sum(f)

#iii)
sort(d)
sort(e)

#iv)
a+f
a*f
a+c # error, different dimensions
a+10
15a # no operation between the two, we can replace it with 15*a
b[26]
f[6:10]

#v)
b[b>50]
sum(b>50)