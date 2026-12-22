# Detect non-numeric values in measurement columns

Attempts numeric conversion and identifies values that are coerced to
`NA`.

## Usage

``` r
check_numeric_conversion(data, data_dict)
```

## Arguments

- data:

  Data frame of input data.

- data_dict:

  Data frame of data dictionary.

## Value

A list of warning issues.
