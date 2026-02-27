#i)
# A: 2x3 using matrix()
A <- matrix(c(3,1,2,4,5,3),nrow = 2, byrow = TRUE)
A

# B: 3x2 using cbind()
B <- cbind(c(-1, 3, -5), c( 2,-4,6))
B

# C: 2x2 using rbind()
C <- rbind(c(7,3), c(2,1))
C

# D: 3x3 (matrix again is fine)
D <- matrix(c(1,2,4,3,5,7,5,7,11),nrow = 3, byrow = TRUE)
D




#ii)
# a) A + B  (not defined, different sizes)
A + B       # gives an error

# b) A + t(B)
A + t(B)

# c) A %*% B   (matrix multiplication)
A %*% B

# d) A * A   (element-wise multiplication)
A * A

# e) solve(D)  (inverse of D)
D_inv <- solve(D)
D_inv

# f) D %*% D_inv
D %*% D_inv





#iii)
# a) C %*% X = A  ->  X = C^{-1} A
X1 <- solve(C, A)
X1

# b) X %*% D = A  ->  X = A D^{-1}
X2 <- A %*% solve(D)
X2

