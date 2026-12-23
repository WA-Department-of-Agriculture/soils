# Create an Excel validation report with conditional formatting

Generates an Excel workbook that includes:

- Original `Data` and `Data Dictionary` sheets

- An `Issues` sheet summarizing validation results

- Conditional formatting to highlight errors and warnings directly in
  the data

## Usage

``` r
create_issue_xlsx(validation_result, output_path)
```

## Arguments

- validation_result:

  Named list produced by
  [`read_soils_input()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/read_soils_input.md)
  and validated by
  [`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md).
  Must include:

  - `data`: data frame of input data

  - `data_dict`: data frame of data dictionary

  - `issues`: list of validation issues produced by
    [`run_all_checks()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/run_all_checks.md)
    or individual check functions.

  - `source`: `"excel"` or `"csv"`

  - `file`: original input file path(s)

- output_path:

  Character. File path where the Excel report will be saved.

## Value

Writes an Excel file to `output_path`.

## Details

The function supports both Excel and CSV input sources and reconstructs
a formatted workbook for review and correction.

The generated workbook includes:

**Issues sheet**

- Guidance text for interpreting issue results

- Summary of errors and warnings

- Styled rows by severity

**Data and Data Dictionary sheets**

- Conditional formatting for:

  - Missing required values

  - Duplicate identifiers

  - Invalid data types

  - Out-of-range values (e.g., coordinates, texture fractions)

  - Non-numeric measurement values

  - Mismatches between data and dictionary

Conditional formatting mirrors validation rules to provide a
spreadsheet-based review and correction workflow.

## Examples

``` r
if (FALSE) { # \dontrun{
# Example pipeline
# Read data
input <- read_soils_input("soil-data.xlsx")

# Check input structure
gate_result <- check_input_structure(input)

# Run all validation checks
validation_result <- run_all_checks(gate_result)

# Report validation results
if (length(validation_result$issues) > 0) {
  soils::format_issues(validation_result$issues)
  soils::create_issue_xlsx(validation_result, "soils-data-issues.xlsx")
}
} # }
```
