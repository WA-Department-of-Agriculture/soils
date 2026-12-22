# Render producer reports in batch

Renders HTML and/or Word versions of the producer report for every
unique year and producer combination in the dataset.

## Usage

``` r
render_reports(
  data,
  input_qmd = "01_producer-report.qmd",
  output_dir = "reports",
  formats = c("html", "docx"),
  move_reports = TRUE
)
```

## Arguments

- data:

  A data frame containing at least `year` and `producer_id` columns.

- input_qmd:

  Path to the Quarto report template. Defaults to
  `"01_producer-report.qmd"`.

- output_dir:

  Directory where rendered reports should be moved. Defaults to
  `"reports"`.

- formats:

  Character vector of output formats to render. Defaults to
  `c("html", "docx")`.

- move_reports:

  Logical. If `TRUE`, move rendered reports into `output_dir`. Defaults
  to `TRUE`.

## Value

Invisibly returns a tibble containing report render metadata.

## Examples

``` r
if (FALSE) { # \dontrun{
# Read processed data
data <- readRDS("data/data-processed.rds")
data <- input$results_wide
# Render all reports in both HTML and MS Word formats
render_reports(data, formats = c("html", "docx"))
} # }
```
