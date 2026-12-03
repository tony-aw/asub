
library(stringi)


wd <- getwd()

example_template <- "


# array ====

gen_array <- function() {
  array(1:24, dim = 4:2, dimnames = list(month.abb[1:4], NULL, NULL))
}

obj <- gen_array()
# obj[1:3, , 1] <- (obj[1:3, , 1])^2:
ss_<method>(obj, n(1:3, 1), c(1, 3), tf = \\(x) x^2)
print(obj)

obj <- gen_array()
# obj[1:2, 1:2, 1:2] <- -1000:
ss_<method>(obj, 1:2, rp = -1000)
print(obj)


obj <- gen_array()
# obj[dim(obj)[1] - 1, dim(obj)[2] - 1, dim(obj)[3] -1] <- -1000:
ss_<method>(obj, ~ .N - 1, rp = -1000)
print(obj)


# data.table ====
obj <- data.table::data.table(
  a = 1:10, b = letters[1:10], c = 11:20, d = factor(letters[1:10])
)
tt_<method>(obj, ~ a < 5 & b != \"a\", is.numeric, tf = \\(x) x^2)
print(obj)



"


replacements <- c(
  "print(obj)", " <- (obj[1:3, , 1])^2", ", tf = \\(x) x^2", ", rp = -1000", "<- -1000"
)

examples_x <- stri_replace_all(
  example_template,
  fixed = c("<method>", replacements),
  replacement = c("x", rep("", length(replacements))),
  vectorize_all = FALSE
)
cat(examples_x)

path <- file.path(dirname(wd), "inst", "examples", "generic_x.R")
readr::write_file(examples_x, path)



examples_set <- stri_replace_all(
  example_template,
  fixed = c("<method>", "array"),
  replacement = c("set", "mutatomic"),
  vectorize_all = FALSE
)
cat(examples_set)

path <- file.path(dirname(wd), "inst", "examples", "generic_set.R")
readr::write_file(examples_set, path)




examples_mod <- stri_replace_all(
  example_template,
  fixed = c("<method>"),
  replacement = c("mod"),
  vectorize_all = FALSE
)
cat(examples_mod)

path <- file.path(dirname(wd), "inst", "examples", "generic_mod.R")
readr::write_file(examples_mod, path)

