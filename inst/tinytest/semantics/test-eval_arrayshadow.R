
# set-up ====
enumerate <- 0L

errorfun <- function(tt) {
  
  if(isFALSE(tt)) stop(print(tt))
}
.cast_ArrayShadow <- asub:::.cast_ArrayShadow
env <- environment()


y1 <- y2 <- matrix(-49:50, 10, 10)
ii_mod(y1, ci_ii(.cast_ArrayShadow(substitute(y1), env), y1 > 0), rp = -1)
ii_mod(y2, y2 > 0, rp = -1)
expect_equal(
  y1, y2
)

y1 <- y2 <- matrix(-49:50, 10, 10)
ss_mod(
  y1,
  ci_ss(.cast_ArrayShadow(y1, env), 1:2), 1:ndim(.cast_ArrayShadow(y1, env)),
  rp = -1
)
ss_mod(y2, 1:2, 1:ndim(y2), rp = -1)
expect_equal(
  y1, y2
)

y1 <- y2 <- matrix(-49:50, 10, 10)
tt_mod(
  y1,
  ci_margin(.cast_ArrayShadow(y1, env), ~ 2:.N, 1L),
  ci_margin(.cast_ArrayShadow(y1, env), ~ 2:.N, 2L),
  rp = -1
)
tt_mod(y2, 2:nrow(y2), 2:ncol(y2), rp = -1)
expect_equal(
  y1, y2
)

enumerate <- enumerate + 3L

