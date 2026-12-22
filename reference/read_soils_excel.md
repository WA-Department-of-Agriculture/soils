# Read soils Excel input file

Reads a single Excel file containing both the `Data` and
`Data Dictionary` sheets and performs readability validation checks.

## Usage

``` r
read_soils_excel(file)
```

## Arguments

- file:

  Character path to a `.xlsx` file.

## Value

A named list with:

- data:

  A data frame containing the `Data` sheet, or `NULL` if unreadable.

- data_dict:

  A data frame containing the `Data Dictionary` sheet, or `NULL` if
  unreadable.

- issues:

  A list of validation issue objects. Empty if no issues were found.
