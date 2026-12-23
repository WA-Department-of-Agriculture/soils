# Read soils input data

Detects input type and reads soils data from either:

- A single Excel file (`.xlsx`) containing `Data` and `Data Dictionary`
  sheets, or

- Two CSV files: one data file and one data dictionary file

## Usage

``` r
read_soils_input(file)
```

## Arguments

- file:

  Character vector. Either:

  - Length 1: path to a `.xlsx` file

  - Length 2: paths to two `.csv` files (data first, dictionary second)

## Value

A named list with:

- data:

  Data frame of input data, or `NULL` if unreadable.

- data_dict:

  Data frame of data dictionary, or `NULL` if unreadable.

- issues:

  A formatted list of validation issue objects. Empty if no issues were
  found.

- source:

  Character string indicating detected input type: `"excel"` or `"csv"`.

- file:

  Original input file path(s).

- passed:

  Logical indicating whether the input passed all initial loading and
  readability checks.

## Details

This function performs only input loading and readability validation.
Structural validation is performed separately by
[`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md).
