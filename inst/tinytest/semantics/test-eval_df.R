
# set-up ====
enumerate <- 0L

errorfun <- function(tt) {
  
  if(isFALSE(tt)) stop(print(tt))
}




# check special symbols ====
`TRUE` <- matrix(as.list(1:20), 5, 4) |> as.data.frame()
expect_silent(
  tt_mod(`TRUE`, 1:2, 1:2, rp = list(-10L))
)
expect_true(
  all(`TRUE`[1:2, 1:2] == -10L)
)

`TRUE` <- matrix(as.list(1:20), 5, 4) |> as.data.frame()
expect_silent(
  tt_mod(`TRUE`, 1:2, 1:2, tf = \(x) -10L)
)
expect_true(
  all(`TRUE`[1:2, 1:2] == -10L)
)

enumerate <- enumerate + 4L


# check overwriting function internal variables ====
# new.dim and new.dimnames are the variable names used inside `%orientbc<-%`
# here we test if variables with the same names in the caller environment interfere at all
x_expr <- sample(letters)

`TRUE` <- matrix(as.list(1:20), 5, 4) |> as.data.frame()
expect_silent(
  tt_mod(`TRUE`, 1:2, 1:2, rp = list(-10L))
)
expect_true(
  all(`TRUE`[1:2, 1:2] == -10L)
)

`TRUE` <- matrix(as.list(1:20), 5, 4) |> data.frame()
expect_silent(
  tt_mod(`TRUE`, 1:2, 1:2, tf = \(x) -10L)
)
expect_true(
  all(`TRUE`[1:2, 1:2] == -10L)
)


enumerate <- enumerate + 4L


# check as returning function ====
temp_tt <- function(x, row, col, use = 1:2, rp, tf) {
  tt_mod(x, row, col, use, rp = rp, tf = tf)
  return(x)
}

`TRUE` <- matrix(as.list(1:20), 5, 4) |> as.data.frame()
x <- `TRUE`
x[1:2, 1:2] <- -10L
expect_equal(
  temp_tt(`TRUE`, 1:2, 1:2, rp = list(-10L)),
  x
)
expect_equal(
  temp_tt(`TRUE`, 1:2, 1:2, tf = \(x) -10L),
  x
)


enumerate <- enumerate + 2L



# check as passing function ====
temp_tt <- function(x, row, col, use = 1:2, rp, tf) {
  env <- parent.frame()
  eval(substitute(tt_mod(x, row, col, use, rp = rp, tf = tf)), envir = env)
  return(x)
}

`TRUE` <- matrix(as.list(1:20), 5, 4) |> as.data.frame()
expect_silent(
  temp_tt(`TRUE`, 1:2, 1:2, rp = list(-10L))
)
expect_true(
  all(`TRUE`[1:2, 1:2] == -10L)
)

`TRUE` <- matrix(as.list(1:20), 5, 4) |> as.data.frame()
expect_silent(
  temp_tt(`TRUE`, 1:2, 1:2, tf = \(x) -10L)
)
expect_true(
  all(`TRUE`[1:2, 1:2] == -10L)
)

enumerate <- enumerate + 4L



# check direct data.frame subsets of lists ====
expected <- out <- list(
  x = as.data.frame(matrix(1:20, 5, 4)),
  y = as.data.frame(matrix(1:20, 4, 5))
)
expected[["x"]][1:2, 1:2] <- -1
tt_mod(out[[c("x")]], 1:2, 1:2, rp = -1)
expect_equal(
  expected, out 
)

enumerate <- enumerate + 1L

# check recursive data.frame subsets of lists ====
expected <- out <- list(
  list1 = list(x = as.data.frame(matrix(1:20, 5, 4)),
               y = as.data.frame(matrix(1:20, 4, 5))),
  list2 = list(letters)
)
expected[[c(1,1)]][1:2, 1:2] <- -1
tt_mod(out[[c(1,1)]], 1:2, 1:2, rp = -1)
expect_equal(
  expected, out 
)


enumerate <- enumerate + 1L

