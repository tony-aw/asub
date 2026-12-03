# Methods to Replace Subsets using R's Native Modification Semantics

Methods to replace subsets.  
Atomic objects are modified using R's native Modification semantics.  
Recursive objects are modified via a careful shallow (not deep) copy.  
  

## Usage

``` r
ii_mod(
  x,
  i = NULL,
  use = 1,
  ...,
  rp,
  tf,
  env = NULL,
  chkdup = getOption("asub.chkdup", FALSE)
)

ss_mod(
  x,
  s = NULL,
  use = Inf,
  ...,
  rp,
  tf,
  env = NULL,
  chkdup = getOption("asub.chkdup", FALSE)
)

tt_mod(
  x,
  row = NULL,
  col = NULL,
  use = 1:2,
  ...,
  rp,
  tf,
  env = NULL,
  chkdup = getOption("asub.chkdup", FALSE)
)
```

## Arguments

- x:

  see
  [asub_supported_structures](https://tony-aw.github.io/asub/reference/aaa03_asub_supported_structures.md).

- i, use, s, row, col:

  See
  [asub_index_args](https://tony-aw.github.io/asub/reference/aaa04_asub_index_args.md).  
  An empty index selection returns the original object unchanged.  

- ...:

  see
  [asub_ellipsis](https://tony-aw.github.io/asub/reference/aaa07_asub_ellipsis.md).

- rp, tf, env:

  see
  [asub_modify](https://tony-aw.github.io/asub/reference/aaa05_asub_modify.md).

- chkdup:

  see
  [asub_options](https://tony-aw.github.io/asub/reference/aaa06_asub_options.md).  
  ![\[for performance: set to
  FALSE\]](figures/for_performance-set_to_FALSE-red.svg)

## Value

Nothing. The object is modified in-place as-if running
`x[...] <- value`  
  

## Details

**Method Dispatch**  
Method dispatching is handled primarily through R's own `[<-` method
dispatch.  
The exception is data.frames, wh **Transform or Replace**  
Specifying argument `tf` will transform the subset.  
Specifying `rp` will replace the subset.  
One cannot specify both `tf` and `rp`. It's either one set or the
other.  
  

## Examples

``` r


# array ====

gen_array <- function() {
  array(1:24, dim = 4:2, dimnames = list(month.abb[1:4], NULL, NULL))
}

obj <- gen_array()
# obj[1:3, , 1] <- (obj[1:3, , 1])^2:
ss_mod(obj, n(1:3, 1), c(1, 3), tf = \(x) x^2)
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

obj <- gen_array()
# obj[1:2, 1:2, 1:2] <- -1000:
ss_mod(obj, 1:2, rp = -1000)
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


obj <- gen_array()
# obj[dim(obj)[1] - 1, dim(obj)[2] - 1, dim(obj)[3] -1] <- -1000:
ss_mod(obj, ~ .N - 1, rp = -1000)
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


# data.table ====
obj <- data.table::data.table(
  a = 1:10, b = letters[1:10], c = 11:20, d = factor(letters[1:10])
)
tt_mod(obj, ~ a < 5 & b != "a", is.numeric, tf = \(x) x^2)
print(obj)
#>         a      b     c      d
#>     <num> <char> <num> <fctr>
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
