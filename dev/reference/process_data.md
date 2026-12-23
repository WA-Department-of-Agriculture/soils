# Process validated soil health data for reporting

Processes validated soil health data and data dictionary objects into
standardized formats used for report generation. This function is
designed to be run within the data preparation pipeline in
`prepare-data.R`.

## Usage

``` r
process_data(validation_result, language = c("English", "Spanish"))
```

## Arguments

- validation_result:

  A named list created from
  [`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md)
  and validated with
  [`run_all_checks()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/run_all_checks.md).
  Must contain:

  - `data`: cleaned lab results data frame

  - `data_dict`: validated data dictionary data frame

  - `passed`: logical indicating whether validation passed without
    errors

- language:

  Character string specifying the report language used for texture
  dictionary synchronization. Must be either `"English"` or `"Spanish"`.
  Defaults to `"English"`.

## Value

A named list containing:

- `results_wide`: processed wide-format data

- `results_long`: tidy long-format measurement data joined with the data
  dictionary

- `data_dict`: processed data dictionary

## Details

Processing steps include:

- Converting `sample_id` and `field_id` columns to character

- Converting measurement columns to numeric

- Classifying soil texture

- Synchronizing texture-related rows in the data dictionary

- Creating formatted labels and ordering variables for reports

- Pivoting measurement data into tidy long format

The returned object is intended to be saved as an `.rds` file and loaded
into the Quarto report template `01_producer-report.qmd`.
