# Package index

## Create a {soils} project

- [`create_soils()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/create_soils.md)
  : Create a project directory for generating soil health reports

## Read, validate, and process data

- [`read_soils_input()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/read_soils_input.md)
  : Read soils input data
- [`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md)
  : Validate input structure
- [`run_all_checks()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/run_all_checks.md)
  : Run all validation checks
- [`create_issue_xlsx()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/create_issue_xlsx.md)
  : Create an Excel validation report with conditional formatting
- [`process_data()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/process_data.md)
  : Process validated soil health data for reporting
- [`classify_texture()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/classify_texture.md)
  : Classify USDA soil texture from particle-size fractions
- [`get_texture_group()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/get_texture_group.md)
  : Get the texture measurement group
- [`sync_dictionary_texture()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/sync_dictionary_texture.md)
  : Synchronize dictionary with texture measurements
- [`get_n_texture_by_var()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/get_n_texture_by_var.md)
  **\[deprecated\]** : Calculate number of samples and most frequent
  texture (deprecated)
- [`summarize_by_project()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/summarize_by_project.md)
  : Summarize samples across the project
- [`summarize_by_var()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/summarize_by_var.md)
  : Summarize producer's samples with averages by grouping variable
- [`format_issues()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/format_issues.md)
  : Format validation issues for CLI or UI output

## Render reports

- [`render_reports()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/render_reports.md)
  : Render producer reports in batch

## Map

- [`prep_for_map()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/prep_for_map.md)
  : Prepare data for interactive mapping

- [`make_interactive_map()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/make_interactive_map.md)
  :

  Make an interactive map of soil sample locations with `leaflet`

- [`make_static_map()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/make_static_map.md)
  :

  Make a static map of soil sample locations with `ggplot2`

## Plots

- [`make_texture_triangle()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/make_texture_triangle.md)
  : Make a textural class triangle

- [`add_texture_points()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/add_texture_points.md)
  : Add points to texture triangle

- [`add_legend()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/add_legend.md)
  : Add a legend to the texture triangle

- [`make_strip_plot()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/make_strip_plot.md)
  : Make a facetted strip plot

- [`theme_facet_strip()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/theme_facet_strip.md)
  : Theme for facetted strip plots

- [`set_scales()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/set_scales.md)
  : Define styles for producer's samples versus all samples

- [`convert_ggiraph()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/convert_ggiraph.md)
  :

  Convert a `ggplot2` plot to an interactive `ggiraph`

## Tables

- [`make_ft()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/make_ft.md)
  : Make a flextable with column names from another data frame
- [`unit_hline()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/unit_hline.md)
  : Add bottom border to specific columns in flextable
- [`format_ft_colors()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/format_ft_colors.md)
  : Conditional formatting of flextable background cell colors
- [`add_field_count_note()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/add_field_count_note.md)
  : Add field count footnote to a flextable
- [`style_ft()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/style_ft.md)
  : Style a flextable
- [`get_table_headers()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/get_table_headers.md)
  : Get table headers for flextable

## Helpers

- [`convert_to_numeric()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/convert_to_numeric.md)
  : Convert measurement columns to numeric
- [`is_column_empty()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/is_column_empty.md)
  : Check if a column is empty
- [`has_complete_row()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/has_complete_row.md)
  : Check if a data frame has at least one complete row for the
  specified columns
- [`calculate_mode()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/calculate_mode.md)
  : Calculate the mode of a categorical variable
- [`pull_unique()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/pull_unique.md)
  : Extract unique values from a single column of a data frame

## Example data

- [`soils_example()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/soils_example.md)
  : Get path to example data
- [`washi_data`](https://wa-department-of-agriculture.github.io/soils/dev/reference/washi_data.md)
  : Example WaSHI data
- [`data_dictionary`](https://wa-department-of-agriculture.github.io/soils/dev/reference/data_dictionary.md)
  : Data dictionary
