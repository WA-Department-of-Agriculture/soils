# Check soil texture fractions

Validates soil particle-size fractions (sand, silt, and clay) in the
input dataset. Requires a `sample_id` column and at least two of
`sand_percent`, `silt_percent`, and `clay_percent` to perform
validation.

## Usage

``` r
check_texture_fractions(df)
```

## Arguments

- df:

  A data frame containing the columns `sample_id`, `sand_percent`,
  `silt_percent`, and `clay_percent`. An optional `texture` column can
  also be provided.

## Value

A list of issues (errors and/or warnings). Returns an empty list if no
issues are found.

## Details

This function does not modify the data. It returns a list of validation
issues that can be combined with other `check_*()` functions and
formatted using
[`format_issues()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/format_issues.md).

Validation rules:

- Warns if fewer than two fraction columns are provided (texture
  validation cannot be performed).

- Warns when exactly one fraction is missing (it can be computed later).

- Errors if any fraction values are outside the range 0–100.

- Errors if all three fractions are present but do not sum to 100 (±1
  tolerance).
