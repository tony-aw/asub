


# mutatomic ====

gen_mutatomic <- function() {
  mutatomic(1:24, dim = 4:2, dimnames = list(month.abb[1:4], NULL, NULL))
}

obj <- gen_mutatomic()
# obj[1:3, , 1] <- (obj[1:3, , 1])^2:
ss_set(obj, n(1:3, 1), c(1, 3), tf = \(x) x^2)
print(obj)

obj <- gen_mutatomic()
# obj[1:2, 1:2, 1:2] <- -1000:
ss_set(obj, 1:2, rp = -1000)
print(obj)


obj <- gen_mutatomic()
# obj[dim(obj)[1] - 1, dim(obj)[2] - 1, dim(obj)[3] -1] <- -1000:
ss_set(obj, ~ .N - 1, rp = -1000)
print(obj)


# data.table ====
obj <- data.table::data.table(
  a = 1:10, b = letters[1:10], c = 11:20, d = factor(letters[1:10])
)
tt_set(obj, ~ a < 5 & b != "a", is.numeric, tf = \(x) x^2)
print(obj)



