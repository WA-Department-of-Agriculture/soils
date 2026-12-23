# Validate input structure

Performs blocking ("gate") checks on input data before running
downstream validation rules.

## Usage

``` r
check_input_structure(input)
```

## Arguments

- input:

  Named list produced by
  [`read_soils_input()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/read_soils_input.md).

## Value

A named list with:

- data:

  Input data frame.

- data_dict:

  Input data dictionary data frame.

- issues:

  A formatted list of validation issue objects. Empty if no issues were
  found.

- passed:

  Logical indicating whether the input passed all gate checks.

- source:

  Character string indicating detected input type: `"excel"` or `"csv"`.

- file:

  Original input file path(s).

## Details

Checks include:

- Required object structure (`data`, `data_dict`)

- Duplicate column names

- Presence of required columns

- At least one data row

Gate checks are blocking validations required before downstream
validation and processing can occur. If any gate checks fail, subsequent
validation functions should not be run.

This function validates only structural requirements and does not
evaluate measurement values, ranges, or data consistency rules.
