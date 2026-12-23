# Run all validation checks

Executes all non-gate validation checks and aggregates validation
issues.

## Usage

``` r
run_all_checks(gate_result)
```

## Arguments

- gate_result:

  Named list produced by
  [`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md).

## Value

A named list with:

- data:

  Validated input data frame.

- data_dict:

  Validated data dictionary data frame.

- issues:

  A list of validation issue objects containing errors and warnings.
  Empty if no issues were found.

- passed:

  Logical indicating whether validation passed with no errors.

- source:

  Character string indicating detected input type: `"excel"` or `"csv"`.

- file:

  Original input file path(s).

## Details

This function assumes that gate checks have already passed and does not
perform structural validation.

Validation checks include:

- Missing required values

- Duplicate identifiers

- Invalid data types

- Non-numeric measurement values

- Mismatches between the data and data dictionary

- Texture fraction validation

- Coordinate validation

Validation passes when no issues with severity `"error"` are present.
Warnings do not prevent downstream processing.
