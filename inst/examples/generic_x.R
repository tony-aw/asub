


# array ====

gen_array <- function() {
  array(1:24, dim = 4:2, dimnames = list(month.abb[1:4], NULL, NULL))
}

obj <- gen_array()
# obj[1:3, , 1]:
ss_x(obj, n(1:3, 1), c(1, 3))


obj <- gen_array()
# obj[1:2, 1:2, 1:2] :
ss_x(obj, 1:2)



obj <- gen_array()
# obj[dim(obj)[1] - 1, dim(obj)[2] - 1, dim(obj)[3] -1] :
ss_x(obj, ~ .N - 1)



# data.table ====
obj <- data.table::data.table(
  a = 1:10, b = letters[1:10], c = 11:20, d = factor(letters[1:10])
)
tt_x(obj, ~ a < 5 & b != "a", is.numeric)




