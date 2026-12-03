x <- array(rnorm(3*3*3), c(3,3,3))
y <- cast_ArrayShadow(substitute(x), environment())
length(y) == length(x)
length(y) == length(x)
