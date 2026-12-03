
# set-up ====
enumerate <- 0L

errorfun <- function(tt) {
  
  if(isFALSE(tt)) stop(print(tt))
}
.rcpp_address <- asub:::.rcpp_address

# In this test file, we check for ii_mod, ss_mod, and tt_mod 2 scenarios:
# -> using it carefully (i.e. don't use the input variable itself to produce indices)
# -> using it sloppy (i.e. use the input variable itself to produce indices)


# ii_mod ====

# careful usage
y1 <- y2 <- y3 <- matrix(rnorm(1e6), 1e4, 100)
ii_mod(y1, 1, rp = -1)
address1 <- .rcpp_address(y1) # get address after first change
ii_mod(y1, 2, rp = -2)
address2 <- .rcpp_address(y1)
expect_equal(
  address1, address2
)
ii_mod(y2, 1, rp = -1)
ii_mod(y3, 1, rp = -1)
expect_equal(
  y2, y3
)

# sloppy usage
y1 <- y2 <- y3 <- matrix(rnorm(1e6), 1e4, 100)
ii_mod(y1, ci_ii(y1, y1 > 0), rp = -1)
address1 <- .rcpp_address(y1) # get address after first change
ii_mod(y1, ci_ii(y1, y1 > 0), rp = -2)
address2 <- .rcpp_address(y1)
expect_equal(
  address1, address2
)
ii_mod(y2, ci_ii(y2, y2 > 0), rp = -1)
ii_mod(y3, ci_ii(y3, y3 > 0), rp = -1)
expect_equal(
  y2, y3
)

enumerate <- enumerate + 4L


# ss_mod ====

# careful usage
y1 <- y2 <- y3 <- matrix(rnorm(1e6), 1e4, 100)
ss_mod(y1, 1:2, rp = -1)
address1 <- .rcpp_address(y1) # get address after first change
ss_mod(y1, 1:2, rp = -2)
address2 <- .rcpp_address(y1)
expect_equal(
  address1, address2
)
ss_mod(y2, 1:2, rp = -1)
ss_mod(y3, 1:2, rp = -1)
expect_equal(
  y2, y3
)


# sloppy usage
y1 <- y2 <- y3 <- matrix(rnorm(1e6), 1e4, 100)
ss_mod(y1,  ci_ss(y1, 1:2), 1:ndim(y1), rp = -1)
address1 <- .rcpp_address(y1) # get address after first change
ss_mod(y1, ci_ss(y1, 1:2), 1:ndim(y1), rp = -2)
address2 <- .rcpp_address(y1)
expect_equal(
  address1, address2
)
ss_mod(y2,  ci_ss(y2, 1:2), 1:ndim(y2), rp = -1)
ss_mod(y3, 1:2, 1:ndim(y3), rp = -1)
expect_equal(y2, y3)

enumerate <- enumerate + 4L


# tt_mod ====

# careful usage
y1 <- y2 <- y3 <- matrix(rnorm(1e6), 1e4, 100)
tt_mod(y1, 1:2, 1:3, rp = -1)
address1 <- .rcpp_address(y1) # get address after first change
tt_mod(y1, 1:2, 1:2, rp = -2)
address2 <- .rcpp_address(y1)
expect_equal(
  address1, address2
)
tt_mod(y2, 1:2, 1:2, rp = -1)
tt_mod(y3, 1:2, 1:2, rp = -1)
expect_equal(
  y2, y3
)

# sloppy usage
y1 <- y2 <- y3 <- matrix(rnorm(1e6), 1e4, 100)
tt_mod(y1, ci_margin(y1, ~ 2:.N, 1L), ci_margin(y1, ~ 2:.N, 2L), rp = -1)
address1 <- .rcpp_address(y1) # get address after first change
tt_mod(y1, ci_margin(y1, ~ 2:.N, 1L), ci_margin(y1, ~ 2:.N, 2L), rp = -2)
address2 <- .rcpp_address(y1)
expect_equal(
  address1, address2
)
tt_mod(y2, ci_margin(y2, ~ 2:.N, 1L), ci_margin(y2, ~ 2:.N, 2L), rp = -1)
tt_mod(y3, ci_margin(y3, ~ 2:.N, 1L), ci_margin(y3, ~ 2:.N, 2L), rp = -1)
expect_equal(
  y2, y3
)

enumerate <- enumerate + 4L

