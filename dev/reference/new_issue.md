# Data validation utilities and checks

Internal validation framework used by the `{soils}` package and Dirt
Data Reports application.

## Usage

``` r
new_issue(severity = c("error", "warning"), message)
```

## Arguments

- severity:

  Character. One of `"error"` or `"warning"`.

- message:

  Character. Description of the issue. May include `cli` formatting.

## Value

A named list with elements:

- severity:

  Issue severity (`"error"` or `"warning"`)

- message:

  Formatted message string

## Details

This file defines a structured system for:

- Creating and managing validation issues (`new_issue()`)

- Formatting output for CLI and UI contexts
  ([`format_issues()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/format_issues.md))

- Performing gate checks on input structure
  ([`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md))

- Running independent validation checks on data and data dictionaries

Validation functions return lists of issues rather than stopping
execution, enabling flexible handling in both console and Shiny
environments.

Create a validation issue

Constructs a standardized validation issue object used throughout the
validation framework.
