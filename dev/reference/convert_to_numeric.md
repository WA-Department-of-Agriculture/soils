# Convert measurement columns to numeric

Converts measurement columns in `data` to numeric using column names
defined in the data dictionary. Optionally validates and reports
non-numeric values that are coerced to `NA`.

## Usage

``` r
convert_to_numeric(data, data_dict, output = c("cli", "ui"), validate = TRUE)
```

## Arguments

- data:

  A data frame containing both metadata and measurement columns.

- data_dict:

  A data frame containing the data dictionary. Must include a
  `column_name` column specifying measurement columns in `data`.

- output:

  Character. Output format for validation messages. One of `"cli"`
  (default) or `"ui"`.

- validate:

  Logical. If `TRUE` (default), runs
  [`check_numeric_conversion()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_numeric_conversion.md)
  and formats any resulting issues using
  [`format_issues()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/format_issues.md).

## Value

A data frame with measurement columns converted to numeric.

## Details

Intended for use during data ingestion and validation in the reporting
workflow.

Non-numeric values in measurement columns, such as character values
commonly used to represent missing or censored measurements (e.g.
`"ND"`, `"<1"`, `"-"`, or `""`), are converted to `NA`. When
`validate = TRUE`, warnings are emitted if non-missing values are
coerced to `NA`, and if entire columns become `NA` after conversion.

Measurement columns are derived from `data_dict$column_name`, excluding
known non-measurement fields such as `"texture"`. Only columns present
in `data` are converted.

When `validate = TRUE`:

- Warnings are issued for values that are coerced to `NA`

- Errors (if any) will stop execution

## Examples

``` r
if (FALSE) { # \dontrun{
# Example data
example_data <- data.frame(
  year        = c(2023, 2023, 2024),
  sample_id   = c("S1", "S2", "S3"),
  field_id    = c("A", "A", "B"),
  ph          = c("6.5", "ND", "7.1"),
  nh4_n_mg_kg = c("12.3", "<1", ""),
  no3_n_mg_kg = c("NA", "NA", "NA"),
  stringsAsFactors = FALSE
)

example_dict <- data.frame(
  column_name = c("ph", "nh4_n_mg_kg", "no3_n_mg_kg"),
  stringsAsFactors = FALSE
)

clean_data <- convert_to_numeric(
  data = example_data,
  data_dict = example_dict
)
} # }
```
