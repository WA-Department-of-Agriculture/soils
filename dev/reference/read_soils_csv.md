# Read CSV input files

Reads two CSV files: one containing the data and one containing the data
dictionary. Performs file name and readability validation checks.

## Usage

``` r
read_soils_csv(file)
```

## Arguments

- file:

  Character vector of length 2.

## Value

A named list with:

- data:

  A data frame containing the data file, or `NULL` if unreadable.

- data_dict:

  A data frame containing the data dictionary file, or `NULL` if
  unreadable.

- issues:

  A list of validation issue objects. Empty if no issues were found.
