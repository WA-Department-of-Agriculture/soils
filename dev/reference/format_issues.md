# Format validation issues for CLI or UI output

Converts a list of validation issues into formatted output suitable for
either console (`cli`) or Shiny UI contexts.

## Usage

``` r
format_issues(issues, output = c("cli", "ui"))
```

## Arguments

- issues:

  List of issues created by
  [`new_issue()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/new_issue.md).

- output:

  Character. One of `"cli"` (default) or `"ui"`.

## Value

- `"cli"`: prints formatted messages with `cli_inform()`. Returns
  invisibly.

- `"ui"`: returns the issue list with ANSI formatting removed.
