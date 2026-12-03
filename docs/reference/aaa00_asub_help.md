# asub: Programmatically Friendly Subset Functions for Array-like and Data.frame-like S3 Objects

asub:  
Programmatically Friendly Sub-set Functions for Array-like and
Data.frame-like S3 Objects.  
  
Provides programmatically friendly sub-set functions for array-like and
data.frame-like S3 objects.

These functions supports array-like objects (including matrices and 1d
vectors), and most types of data.frames, and may be more convenient
alternatives to the `[` and `[<-` operators, whilst maintaining similar
performance.

Some nice properties of these functions include, but are not limited to,
the following:

1.  Programmatic sub-set operations on arrays without wasteful use of
    [`do.call()`](https://rdrr.io/r/base/do.call.html).

2.  The `[` and `[<-` operators use different syntax- and modification
    semantics rule-sets for different data.frame-like types
    (data.frames, data.tables, tibbles, tidytables, etc.);  
    The 'asub' functions use the same consistent rule-sets for the
    different data.frame-like types.

3.  Unlike the `[` and `[<-` operators, the 'asub' functions will
    operate on duplicate names (not just the first match), use
    consistent syntax for inverting indices, give an error for
    out-of-bounds indices, and support the use of advanced indices
    through formulas.

4.  The `[<-` operator only supports native copy-on-modify semantics for
    most classes;  
    The 'asub' functions provide explicit pass-by-reference semantics as
    well as R's native semantics, and do so safely and memory
    efficiently.

5.  All of the functions provided by 'asub' are programmatically
    friendly (no Non-Standard Evaluation).  
      

## Goal

Among programming languages, 'R' has perhaps one of the most flexible
and comprehensive sub-setting functionality, provided by the square
brackets operators (`[`, `[<-`).  
But in some situations the square brackets operators are occasionally
less than optimally convenient for arrays.  
  
The Goal of the 'asub' package is not to replace the square-brackets
operators, but to provide **alternative** sub-setting functions for
array-like and data.frame-like objects, to be used in situations where
the square bracket operators are inconvenient.  
  

## Quick Start Guide

For the Quick Start Guide, see:  
<https://tony-aw.github.io/asub/articles/asub.html>.  
  

## Overview Help Pages

**Essentials**  
The essential documentation is split into the following help pages:

- [asub_methods](https://tony-aw.github.io/asub/reference/aaa01_asub_methods.md):  
  Lists the main methods provided by 'asub'.  
  Also explains the method dispatch system in 'asub'.

- [asub_index_fundamentals](https://tony-aw.github.io/asub/reference/aaa02_asub_index_fundamentals.md):  
  Explains the essential fundamentals of the indexing forms in 'asub'.

- [asub_keywords](https://tony-aw.github.io/asub/reference/aaa11_asub_keywords.md):  
  Explains the usage of keywords in the main methods of 'asub'.  
    

**Arguments**  
The methods in 'asub' share a lot of common arguments.  
The explanations for these common arguments are given in the following
help pages:

- [asub_supported_structures](https://tony-aw.github.io/asub/reference/aaa03_asub_supported_structures.md):  
  Lists the structures that are supported by 'asub', and explains some
  related terminology.

- [asub_index_args](https://tony-aw.github.io/asub/reference/aaa04_asub_index_args.md):  
  Explains the common indexing arguments used in the main S3 methods.

- [asub_modify](https://tony-aw.github.io/asub/reference/aaa05_asub_modify.md):  
  Explains the modification-related arguments, and other essential
  information regarding modification.

- [asub_options](https://tony-aw.github.io/asub/reference/aaa06_asub_options.md):  
  Lists and explains the options the user can specify in 'asub'.  
    

**Pass-By-Reference**  
The following help pages explain the pass-by-reference semantics
provided by 'asub', and only need to be read when planning to use those
semantics:

- [asub_PassByReference](https://tony-aw.github.io/asub/reference/aaa09_asub_PassByReference.md):  
  Explains Pass-by-Reference semantics, and its important consequences.

- [asub_coercion](https://tony-aw.github.io/asub/reference/aaa10_asub_coercion.md):  
  Explains the difference in coercion rules between modification through
  Pass-by-Reference semantics and modification through copy (i.e.
  pass-by-value).  
    

## Helper Functions

A couple of convenience functions, and helper functions for creating
ranges, sequences, and indices (often needed in sub-setting) are
provided:

- [n](https://tony-aw.github.io/asub/reference/nest.md): Nested version
  of [c](https://rdrr.io/r/base/c.html), and short-hand for
  [list](https://rdrr.io/r/base/list.html).

- [ndim](https://tony-aw.github.io/asub/reference/size.md): Get the
  number of dimensions of an object.

- [ss2coord](https://tony-aw.github.io/asub/reference/ss2ii.md),
  [coord2ii](https://tony-aw.github.io/asub/reference/ss2ii.md): Convert
  subscripts (dimensional array indices) to coordinates, coordinates to
  flat indices, and vice-versa.

- [match_all](https://tony-aw.github.io/asub/reference/match_all.md):
  Find all matches, of one vector in another, taking into account the
  order and any duplicate values of both vectors.

- Computing indices:  
  [idx_by](https://tony-aw.github.io/asub/reference/idx_by.md) to
  compute grouped indices.  
    

## References

The badges shown in the documentation of this R-package were made using
the services of: <https://shields.io/>

## Author

**Author, Maintainer**: Tony Wilkes <tony_a_wilkes@outlook.com>
([ORCID](https://orcid.org/0000-0001-9498-8379))
