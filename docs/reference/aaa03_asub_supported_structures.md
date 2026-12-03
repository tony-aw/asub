# Supported Structures

'asub' supports arrays, vectors, and data.frames.  
  
One can generally divide the structures supported by 'asub' along 3 key
properties:

- atomic vs recursive:  
  Types `logical`, `integer`, `double`, `complex`, `character`, and
  `raw` are [`atomic`](https://rdrr.io/r/base/is.recursive.html).  
  Lists and data.frames are
  [`recursive`](https://rdrr.io/r/base/is.recursive.html).

- dimensionality:  
  Whether an object is a vector, array, or data.frame.  
  Note that a matrix is simply an array with 2 dimensions.

- mutability:  
  Base R's S3 classes (except Environments) are generally
  semi-immutable:  
  Modifying the object will create a copy (called 'copy-on-modify').  
  Though 'R' is sometimes smart enough not to make a copy if it is not
  necessary.  
  'asub also supports `data.tables` and
  [mutatomic](https://tony-aw.github.io/asub/reference/mutatomic_class.md)
  objects, which are mutable:  
  If desired, one can modify them without copy using [pass-by-reference
  semantics](https://tony-aw.github.io/asub/reference/aaa09_asub_PassByReference.md).  
    

**Supported Structures**  

'asub' supports the following immutable structures:

- basic `atomic` classes  
  (atomic vectors and arrays).

- [factor](https://rdrr.io/r/base/factor.html).  

- basic list classes  
  (recursive vectors and arrays).  

- [data.frame](https://rdrr.io/r/base/data.frame.html)  
  (including the classes `tibble`, `sf-data.frame` and `sf-tibble`).  
    

'asub' supports the following mutable structures:

- [mutatomic](https://tony-aw.github.io/asub/reference/mutatomic_class.md)  
  (`mutatomic` vectors and arrays);

- [data.table](https://rdrr.io/pkg/data.table/man/data.table.html)  
  (including the classes `tidytable`, `sf-data.table`, and
  `sf-tidytable`).  
    

The methods provided by 'asub', like any method, can be extended (by
other 'R' package authors) to support additional classes that are not
already supported natively by 'asub'.  
  

## Details

**Atomic vs Recursive**  
Atomic and recursive objects are quite different from each other in some
ways:

- **homo- or heterogeneous**: an atomic object can only have values of
  one data type.  
  recursive objects can hold values of any combination of data types.

- **nesting**: Recursive objects can be nested, while atomic objects
  cannot be nested.

- **copy and coercion effect**: One can coerce or copy a subset of a
  recursive object, without copying the rest of the object. For atomic
  objects, however, a coercion or copy operation coerces or copies the
  entire vector (ignoring attributes).

- **vectorization**: most vectorized operations generally work on atomic
  objects, whereas recursive objects often require loops or apply-like
  functions.  
  Therefore, when transforming recursive objects using the `*_mod` and
  `*_set` methods, 'asub' will apply transformation via
  [lapply](https://rdrr.io/r/base/lapply.html).

- **recursive subsets**: Recursive objects distinguish between "regular"
  subset operations (in base R using `[`, `[<-`), and recursive subset
  operations (in base R using `[[`, `[[<-`).  
  See the [lst_rec](https://tony-aw.github.io/asub/reference/lst_rec.md)
  method and the
  [dropl](https://tony-aw.github.io/asub/reference/dropl.md) helper
  function.  
  For atomic objects, these 2 have no meaningful difference (safe for
  perhaps some minor attribute handling).  

- **views**: For recursive objects, one can create a View of a recursive
  subset (see also
  [asub_coercion](https://tony-aw.github.io/asub/reference/aaa10_asub_coercion.md)).  
  Subset views do not exist for atomic objects.  
    

**Dimensionality**  
'asub' supports dimensionless or vector objects (i.e.
[ndim](https://tony-aw.github.io/asub/reference/size.md)` == 0L`).  
asub' supports arrays (see [is.array](https://rdrr.io/r/base/array.html)
and [is.matrix](https://rdrr.io/r/base/matrix.html)); note that a matrix
is simply an array with 2 dimensions.  
'asub' also supports data.frame-like objects (see
[is.data.frame](https://rdrr.io/r/base/as.data.frame.html)).  
Specifically, asub' supports a wide variety of data.frame classes:  
`data.frame`, `data.table`, `tibble`, `tidytable`;  
'asub' also supports their 'sf'-package compatible counter-parts:  
`sf-data.frame`, `sf-data.table`, `sf-tibble`, `sf-tidytable`.  
  
Dimensionless vectors and dimensional arrays are supported in both their
atomic and recursive forms.  
Data.frame-like objects, in contrast, only exist in the recursive form
(and, as stated, are supported by 'asub').  
Recursive vectors, recursive matrices, and recursive arrays, are
collectively referred to as "lists" in the 'asub' documentation.  
  
Note that the dimensionality of data.frame-like objects is not the same
as the dimensionality of (recursive) arrays/matrices.  
For example:  
For any array/matrix `x`, it holds that `length(x) == prod(dim(x))`.  
But for any data.frame `x`, it is the case that
`length(x) == ncol(x)`.  
  

**Mutable vs Immutable**  
Most of base R's S3 classes (except Environments) are generally
immutable:  
Modifying the object will create a copy (called 'copy-on-modify').  
They have no explicit
[pass-by-reference](https://tony-aw.github.io/asub/reference/aaa09_asub_PassByReference.md)
semantics.  
  
Supported mutable structures:

- 'asub' supports the mutable `data.table` class  
  (and thus also `tidytable`, which inherits from `data.table`).

- 'asub' supports the
  [mutatomic](https://tony-aw.github.io/asub/reference/mutatomic_class.md)
  class.  
  [mutatomic](https://tony-aw.github.io/asub/reference/mutatomic_class.md)
  objects are the same as atomic objects, except they are mutable (hence
  the name).  
    

Supported immutable structures:  
Atomic and recursive vectors/matrices/arrays, data.frames, and
tibbles.  
  
All the functions in the 'asub' package with the word "set" in their
name perform [pass-by-reference
modification](https://tony-aw.github.io/asub/reference/aaa09_asub_PassByReference.md),
and thus only work on mutable structures.  
All other functions work the same way for both mutable and immutable
structures.  
  

**Vectors that are not "Array-like"**  
'asub' was designed for array-like S3 objects and dat.frame-like S3
objects.  
Objects like Factors (a vector representing categories or
dummy-matrices), and various date-time objects, are not array-like.  
However, in principle most functions from 'asub', except those
performing [pass-by-reference
modification](https://tony-aw.github.io/asub/reference/aaa09_asub_PassByReference.md),
should work on these special vectors also.  
  
There are highly specialized packages to handle special atomic
objects.  
For example, the 'anytime' package to handle date-time objects.  
  

**Not Supported S3 structures**  
Key-Values storage S3 structures, such as environments, are not
supported by 'asub'.  
  
