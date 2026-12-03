# Methods to Modify Subsets of a Mutable Object By Reference

Methods to replace or transform a subset of a [supported mutable
object](https://tony-aw.github.io/asub/reference/aaa03_asub_supported_structures.md)
using [pass-by-reference
semantics](https://tony-aw.github.io/asub/reference/aaa09_asub_PassByReference.md).  

## Usage

``` r
ii_set(x, i = NULL, use = 1, ..., rp, tf)

ss_set(x, s = NULL, use = Inf, ..., rp, tf)

tt_set(x, row = NULL, col = NULL, use = 1:2, ..., rp, tf)

# Default S3 method
ii_set(
  x,
  i = NULL,
  use = 1,
  ...,
  rp,
  tf,
  chkdup = getOption("asub.chkdup", FALSE)
)

# Default S3 method
ss_set(
  x,
  s = NULL,
  use = Inf,
  ...,
  rp,
  tf,
  chkdup = getOption("asub.chkdup", FALSE)
)

# Default S3 method
tt_set(
  x,
  row = NULL,
  col = NULL,
  use = 1:2,
  ...,
  rp,
  tf,
  chkdup = getOption("asub.chkdup", FALSE)
)

# S3 method for class 'data.table'
tt_set(
  x,
  row = NULL,
  col = NULL,
  use = 1:2,
  ...,
  rp,
  tf,
  chkdup = getOption("asub.chkdup", FALSE)
)
```

## Arguments

- x:

  a **variable** belonging to one of the [supported mutable
  classes](https://tony-aw.github.io/asub/reference/aaa03_asub_supported_structures.md).  

- i, use, s, row, col:

  See
  [asub_index_args](https://tony-aw.github.io/asub/reference/aaa04_asub_index_args.md).  
  An empty index selection leaves the original object unchanged.  

- ...:

  see
  [asub_ellipsis](https://tony-aw.github.io/asub/reference/aaa07_asub_ellipsis.md).

- rp, tf:

  see
  [asub_modify](https://tony-aw.github.io/asub/reference/aaa05_asub_modify.md).

- chkdup:

  see
  [asub_options](https://tony-aw.github.io/asub/reference/aaa06_asub_options.md).  
  ![\[for performance: set to
  FALSE\]](figures/for_performance-set_to_FALSE-red.svg)  

## Value

Returns: VOID. This method modifies the object by reference.  
Do not use assignments like `x <- ii_set(x, ...)`.  
Since this function returns void, you'll just get `NULL`.  
  

## Details

**Transform or Replace**  
Specifying argument `tf` will transform the subset. Specifying `rp` will
replace the subset. One cannot specify both `tf` and `rp`. It's either
one set or the other.  
  

## Examples

``` r


# mutatomic ====

gen_mutatomic <- function() {
  mutatomic(1:24, dim = 4:2, dimnames = list(month.abb[1:4], NULL, NULL))
}

obj <- gen_mutatomic()
# obj[1:3, , 1] <- (obj[1:3, , 1])^2:
ss_set(obj, n(1:3, 1), c(1, 3), tf = \(x) x^2)
#> coercing replacement to integer
print(obj)
#> , , 1
#> 
#>     [,1] [,2] [,3]
#> Jan    1   25   81
#> Feb    4   36  100
#> Mar    9   49  121
#> Apr    4    8   12
#> 
#> , , 2
#> 
#>     [,1] [,2] [,3]
#> Jan   13   17   21
#> Feb   14   18   22
#> Mar   15   19   23
#> Apr   16   20   24
#> 
#> mutatomic 
#> typeof:  integer 

obj <- gen_mutatomic()
# obj[1:2, 1:2, 1:2] <- -1000:
ss_set(obj, 1:2, rp = -1000)
#> coercing replacement to integer
print(obj)
#> , , 1
#> 
#>      [,1]  [,2] [,3]
#> Jan -1000 -1000    9
#> Feb -1000 -1000   10
#> Mar     3     7   11
#> Apr     4     8   12
#> 
#> , , 2
#> 
#>      [,1]  [,2] [,3]
#> Jan -1000 -1000   21
#> Feb -1000 -1000   22
#> Mar    15    19   23
#> Apr    16    20   24
#> 
#> mutatomic 
#> typeof:  integer 


obj <- gen_mutatomic()
# obj[dim(obj)[1] - 1, dim(obj)[2] - 1, dim(obj)[3] -1] <- -1000:
ss_set(obj, ~ .N - 1, rp = -1000)
#> coercing replacement to integer
print(obj)
#> , , 1
#> 
#>     [,1]  [,2] [,3]
#> Jan    1     5    9
#> Feb    2     6   10
#> Mar    3 -1000   11
#> Apr    4     8   12
#> 
#> , , 2
#> 
#>     [,1] [,2] [,3]
#> Jan   13   17   21
#> Feb   14   18   22
#> Mar   15   19   23
#> Apr   16   20   24
#> 
#> mutatomic 
#> typeof:  integer 


# data.table ====
obj <- data.table::data.table(
  a = 1:10, b = letters[1:10], c = 11:20, d = factor(letters[1:10])
)
tt_set(obj, ~ a < 5 & b != "a", is.numeric, tf = \(x) x^2)
print(obj)
#>         a      b     c      d
#>     <int> <char> <int> <fctr>
#>  1:     1      a    11      a
#>  2:     4      b   144      b
#>  3:     9      c   169      c
#>  4:    16      d   196      d
#>  5:     5      e    15      e
#>  6:     6      f    16      f
#>  7:     7      g    17      g
#>  8:     8      h    18      h
#>  9:     9      i    19      i
#> 10:    10      j    20      j


```
