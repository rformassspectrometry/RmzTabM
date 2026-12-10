# Convert values to CV parameter

Wraps each element of `x` in the `"[,,value,]"` format. `NULL` elements
are returned unchanged.

## Usage

``` r
as.CvParameter(x)
```

## Arguments

- x:

  A list or vector. Each element is converted individually.

## Value

A list the same length as `x`, where each non-`NULL` element is a
character string of the form `"[,,value,]"`.

## Author

Gabriele Tomè

## Examples

``` r

as.CvParameter(list(c("A", "B"), NULL, "C"))
#> [[1]]
#> [1] "[,,A,]" "[,,B,]"
#> 
#> [[2]]
#> NULL
#> 
#> [[3]]
#> [1] "[,,C,]"
#> 
```
