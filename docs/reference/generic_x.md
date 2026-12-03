# Methods to Extract, Exchange, Exclude, or Duplicate Subsets of an Object

Methods to extract, exchange, exclude, or duplicate (i.e. repeat x
times) subsets of an object.  
  

## Usage

``` r
ii_x(x, i = NULL, use = 1, ...)

ss_x(x, s = NULL, use = Inf, ...)

tt_x(x, row = NULL, col = NULL, use = 1:2, ...)

ii_x(x, i = NULL, use = 1, ...)

ss_x(x, s = NULL, use = Inf, ...)

tt_x(x, row = NULL, col = NULL, use = 1:2, ...)
```

## Arguments

- x:

  see
  [asub_supported_structures](https://tony-aw.github.io/asub/reference/aaa03_asub_supported_structures.md).

- i, use, s, row, col:

  See
  [asub_index_args](https://tony-aw.github.io/asub/reference/aaa04_asub_index_args.md).  
  Duplicates are allowed, resulting in duplicated indices.  
  An empty index selection results in an empty object of length 0.  

- ...:

  see
  [asub_ellipsis](https://tony-aw.github.io/asub/reference/aaa07_asub_ellipsis.md).

## Value

Returns a copy of the sub-setted object.

## Examples

``` r


# array ====

gen_array <- function() {
  array(1:24, dim = 4:2, dimnames = list(month.abb[1:4], NULL, NULL))
}

obj <- gen_array()
# obj[1:3, , 1]:
ss_x(obj, n(1:3, 1), c(1, 3))
#> , , 1
#> 
#>     [,1] [,2] [,3]
#> Jan    1    5    9
#> Feb    2    6   10
#> Mar    3    7   11
#> 


obj <- gen_array()
# obj[1:2, 1:2, 1:2] :
ss_x(obj, 1:2)
#> , , 1
#> 
#>     [,1] [,2]
#> Jan    1    5
#> Feb    2    6
#> 
#> , , 2
#> 
#>     [,1] [,2]
#> Jan   13   17
#> Feb   14   18
#> 



obj <- gen_array()
# obj[dim(obj)[1] - 1, dim(obj)[2] - 1, dim(obj)[3] -1] :
ss_x(obj, ~ .N - 1)
#> , , 1
#> 
#>     [,1]
#> Mar    7
#> 



# data.table ====
obj <- data.table::data.table(
  a = 1:10, b = letters[1:10], c = 11:20, d = factor(letters[1:10])
)
tt_x(obj, ~ a < 5 & b != "a", is.numeric)
#>        a     c
#>    <int> <int>
#> 1:     2    12
#> 2:     3    13
#> 3:     4    14



```
