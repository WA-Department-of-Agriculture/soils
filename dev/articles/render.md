# Render your reports

Render a single report at a time with the RStudio user interface, or
programmatically render all reports (for all producers and in all
formats) with the `render_reports.R` script.

Both approaches use your processed data. Before rendering, run
`prepare-data.R` to create `data/data-processed.rds`. Run it again
whenever your data or data dictionary change. If it reports errors, fix
them and rerun before rendering. Carefully review any warnings.

## One at a time using RStudio

To generate and preview the report with the default parameters[^1], use
the `Render` button or keyboard shortcut (`Ctrl + Shift + K`). Use this
workflow to quickly iterate on content and style. For HTML reports,
check the `Render on Save` option to automatically update the preview
whenever you save the document.

![](../reference/figures/render.png)

The [**Render the example
reports**](https://wa-department-of-agriculture.github.io/soils/articles/render-example.html)
tutorial provides additional details on rendering reports with the
RStudio user interface.

## All at once using `render-reports.R`

`render-reports.R` reads the processed data and passes it to
[`soils::render_reports()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/render_reports.md),
which generates the reports in both HTML and MS Word formats and then
moves them to a folder called `reports` in the project directory.

1.  Run `prepare-data.R`, if you haven’t since your data last changed.

2.  Open `render-reports.R` and click `Source` to generate all reports
    in all formats at once.

### Render a subset of reports

To render reports for only a subset of producers, filter the data to
include only this subset. The example below renders reports only for two
producers from 2024.

``` r

# Optional: Filter data to create reports for only a subset of producers
data <- data |>
  dplyr::filter(year %in% c(2024) & producer_id %in% c("GEH01", "JFG09"))
```

### Change the formats or output folder

Set `formats = "html"` or `formats = "docx"` to render only one format.

Change `output_dir` to move the reports to a different folder.

``` r

# Render all reports
soils::render_reports(
  data = data,
  # Formats of reports - interactive HTML and/or static MS Word docx
  formats = c("html", "docx"),
  # Directory where rendered reports should be moved.
  output_dir = "reports"
)
```

## Video demo

[Sign
in](https://accounts.google.com/ServiceLogin?service=wise&passive=1209600&osid=1&continue=https://drive.google.com/file/d/1BBeXP6G28Y4E1IY0nJJfw8V0-8jcVh7Q/preview&followup=https://drive.google.com/file/d/1BBeXP6G28Y4E1IY0nJJfw8V0-8jcVh7Q/preview&ec=GAZAGQ)

[^1]: The default parameters are the `producer_id` and `year`
    combination that was set in the YAML header of
    `01_producer-report.qmd.`
