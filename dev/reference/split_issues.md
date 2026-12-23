# Split validation issues by severity

Separates a list of issues into errors and warnings.

## Usage

``` r
split_issues(issues)
```

## Arguments

- issues:

  List of issues created by
  [`new_issue()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/new_issue.md).

## Value

A named list with:

- errors:

  List of error issues

- warnings:

  List of warning issues
