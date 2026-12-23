# Prepare your data

You can immediately install {soils}, create a new template project, and
render example reports, as demonstrated in the last two tutorials.
However, you will need to customize and edit the content to fit your
project, shown in the next three tutorials: [**Customize &
write**](https://wa-department-of-agriculture.github.io/soils/dev/articles/customize.md),
[**Render your
reports**](https://wa-department-of-agriculture.github.io/soils/dev/articles/render.md),
and
[**Troubleshoot**](https://wa-department-of-agriculture.github.io/soils/dev/articles/troubleshoot.md).

This tutorial covers requirements for the data and data dictionary, and
then describes the steps in the `prepare-data.R` script, which reads,
validates, and processes your data **before** you render any reports.

## Example data and data dictionary

Load the package and call the dataframes by name as shown below.

**Load {soils} and see first five rows of each dataframe**

``` r

library(soils)
head(washi_data, 5) |> knitr::kable()
```

| year | sample_id | farm_name | producer_id | field_id | county | crop | longitude | latitude | texture | sand_percent | silt_percent | clay_percent | bd_g_cm3 | pmn_lb_ac | nh4_n_mg_kg | no3_n_mg_kg | poxc_mg_kg | ph | ec_mmhos_cm | k_mg_kg | ca_mg_kg | mg_mg_kg | na_mg_kg | cec_meq_100g | b_mg_kg | cu_mg_kg | fe_mg_kg | mn_mg_kg | s_mg_kg | zn_mg_kg | total_c_percent | total_n_percent | ace_g_protein_kg_soil | min_c_96hr_mg_c_kg_day | p_olsen_mg_kg | wsa_percent | om_percent | toc_percent | whc_in_ft | inorganic_c_percent |
|---:|:---|:---|:---|:---|:---|:---|---:|---:|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2023 | 23-WUY05-01 | Farm 150 | WUY05 | Field 01 | County 9 | Hay/Silage | -119 | 49 | Clay Loam | 44 | 23 | 33 | 1.30 | 67.13 | 1.6 | 9.2 | 496 | 6.7 | 0.42 | 498 | 1380 | 145.2 | 16.1 | 7.8 | 0.22 | 0.6 | 26 | 1.5 | 4.29 | 1.7 | 1.85 | 0.16 | 6.74 | 35.6 | 15 | 88.5 | 4.5 | 1.85 | 1.01 | NA |
| 2022 | 22-RHM05-02 | Farm 085 | RHM05 | Field 02 | County 18 | Green Manure | -123 | 47 | Sandy Loam | 69 | 21 | 10 | 0.88 | 129.97 | 21.6 | 6.1 | 571 | 5.9 | 0.05 | 198 | 780 | 96.8 | 20.7 | 10.5 | 0.09 | 0.4 | 28 | 2.7 | 9.41 | 0.8 | 2.88 | 0.18 | 21.50 | 30.0 | 37 | 92.6 | 5.8 | 2.88 | 1.08 | NA |
| 2022 | 22-ENR07-02 | Farm 058 | ENR07 | Field 02 | County 11 | Vegetable | -122 | 47 | Silt Loam | 11 | 79 | 10 | 1.21 | 122.17 | 8.1 | 25.3 | 419 | 6.3 | 0.60 | 294 | 1760 | 266.2 | 20.7 | 13.0 | 0.41 | 4.2 | 141 | 4.1 | 26.73 | 4.2 | 1.68 | 0.14 | 10.90 | 15.0 | 73 | 91.3 | 2.4 | 1.68 | 2.77 | NA |
| 2022 | 22-ZTD04-03 | Farm 061 | ZTD04 | Field 03 | County 13 | Herb | -120 | 46 | Silt Loam | 36 | 51 | 13 | 1.37 | 95.24 | 13.8 | 16.9 | 424 | 6.8 | 2.18 | 229 | 3380 | 738.1 | 80.5 | 14.4 | 0.72 | 1.1 | 37 | 11.5 | 51.70 | 2.4 | 1.40 | 0.12 | 5.53 | 67.5 | 30 | 94.3 | 2.9 | 1.40 | 1.93 | NA |
| 2023 | 23-WUY05-03 | Farm 150 | WUY05 | Field 03 | County 9 | Pasture, Seeded | -119 | 49 | Sandy Loam | 64 | 33 | 3 | 1.22 | 111.35 | 3.9 | 6.7 | 547 | 7.6 | 0.60 | 273 | 2820 | 193.6 | 13.8 | 10.1 | 0.25 | 0.7 | 15 | 1.7 | 3.29 | 0.8 | 1.65 | 0.16 | 4.20 | 50.6 | 8 | 84.6 | 6.7 | 1.53 | 1.28 | 0.12 |

``` r

head(data_dictionary, 5) |> knitr::kable()
```

| measurement_group | column_name  | abbr         | unit  |
|:------------------|:-------------|:-------------|:------|
| Physical          | texture      | Texture      | NA    |
| Physical          | sand_percent | Sand         | %     |
| Physical          | silt_percent | Silt         | %     |
| Physical          | clay_percent | Clay         | %     |
| Physical          | bd_g_cm3     | Bulk Density | g/cm³ |

### Data template

Your data must contain the required columns below, and each soil
measurement must be in its own column, as shown in `washi_data`.

**Glimpse at the example data**

``` r

dplyr::glimpse(washi_data)
#> Rows: 100
#> Columns: 41
#> $ year                   <int> 2023, 2022, 2022, 2022, 2023, 2022, 2023, 2022,…
#> $ sample_id              <chr> "23-WUY05-01", "22-RHM05-02", "22-ENR07-02", "2…
#> $ farm_name              <chr> "Farm 150", "Farm 085", "Farm 058", "Farm 061",…
#> $ producer_id            <chr> "WUY05", "RHM05", "ENR07", "ZTD04", "WUY05", "B…
#> $ field_id               <chr> "Field 01", "Field 02", "Field 02", "Field 03",…
#> $ county                 <chr> "County 9", "County 18", "County 11", "County 1…
#> $ crop                   <chr> "Hay/Silage", "Green Manure", "Vegetable", "Her…
#> $ longitude              <int> -119, -123, -122, -120, -119, -117, -118, -117,…
#> $ latitude               <int> 49, 47, 47, 46, 49, 47, 49, 47, 48, 48, 46, 47,…
#> $ texture                <chr> "Clay Loam", "Sandy Loam", "Silt Loam", "Silt L…
#> $ sand_percent           <int> 44, 69, 11, 36, 64, 24, 80, 22, 62, 48, 80, 69,…
#> $ silt_percent           <int> 23, 21, 79, 51, 33, 62, 16, 57, 26, 45, 14, 27,…
#> $ clay_percent           <int> 33, 10, 10, 13, 3, 14, 4, 21, 12, 7, 6, 4, 10, …
#> $ bd_g_cm3               <dbl> 1.30, 0.88, 1.21, 1.37, 1.22, 1.14, 1.44, 1.24,…
#> $ pmn_lb_ac              <dbl> 67.13, 129.97, 122.17, 95.24, 111.35, 61.92, -7…
#> $ nh4_n_mg_kg            <dbl> 1.6, 21.6, 8.1, 13.8, 3.9, 12.4, 2.4, 12.4, 2.3…
#> $ no3_n_mg_kg            <dbl> 9.2, 6.1, 25.3, 16.9, 6.7, 4.3, 21.5, 7.4, 2.3,…
#> $ poxc_mg_kg             <int> 496, 571, 419, 424, 547, 235, 501, 480, 965, 10…
#> $ ph                     <dbl> 6.7, 5.9, 6.3, 6.8, 7.6, 5.5, 5.5, 5.9, 6.3, 6.…
#> $ ec_mmhos_cm            <dbl> 0.42, 0.05, 0.60, 2.18, 0.60, 0.81, 0.55, 0.34,…
#> $ k_mg_kg                <int> 498, 198, 294, 229, 273, 372, 289, 355, 253, 73…
#> $ ca_mg_kg               <int> 1380, 780, 1760, 3380, 2820, 1480, 1140, 2080, …
#> $ mg_mg_kg               <dbl> 145.2, 96.8, 266.2, 738.1, 193.6, 229.9, 133.1,…
#> $ na_mg_kg               <dbl> 16.1, 20.7, 20.7, 80.5, 13.8, 16.1, 23.0, 16.1,…
#> $ cec_meq_100g           <dbl> 7.8, 10.5, 13.0, 14.4, 10.1, 12.4, 12.9, 14.8, …
#> $ b_mg_kg                <dbl> 0.22, 0.09, 0.41, 0.72, 0.25, 0.18, 0.12, 0.21,…
#> $ cu_mg_kg               <dbl> 0.6, 0.4, 4.2, 1.1, 0.7, 1.0, 0.5, 1.4, 1.1, 0.…
#> $ fe_mg_kg               <int> 26, 28, 141, 37, 15, 64, 44, 85, 129, 31, 86, 3…
#> $ mn_mg_kg               <dbl> 1.5, 2.7, 4.1, 11.5, 1.7, 9.0, 4.4, 17.1, 9.9, …
#> $ s_mg_kg                <dbl> 4.29, 9.41, 26.73, 51.70, 3.29, 4.51, 9.13, 8.2…
#> $ zn_mg_kg               <dbl> 1.7, 0.8, 4.2, 2.4, 0.8, 0.5, 34.0, 0.9, 7.8, 0…
#> $ total_c_percent        <dbl> 1.85, 2.88, 1.68, 1.40, 1.65, 1.55, 2.25, 2.37,…
#> $ total_n_percent        <dbl> 0.16, 0.18, 0.14, 0.12, 0.16, 0.13, 0.15, 0.17,…
#> $ ace_g_protein_kg_soil  <dbl> 6.74, 21.50, 10.90, 5.53, 4.20, 10.30, 7.73, 6.…
#> $ min_c_96hr_mg_c_kg_day <dbl> 35.60, 30.00, 15.00, 67.50, 50.60, 25.50, 30.60…
#> $ p_olsen_mg_kg          <int> 15, 37, 73, 30, 8, 33, 27, 29, 40, 16, 19, 11, …
#> $ wsa_percent            <dbl> 88.5, 92.6, 91.3, 94.3, 84.6, 86.6, 86.9, 82.5,…
#> $ om_percent             <dbl> 4.5, 5.8, 2.4, 2.9, 6.7, 3.2, 27.0, 4.2, 7.9, 5…
#> $ toc_percent            <dbl> 1.85, 2.88, 1.68, 1.40, 1.53, 1.55, 2.25, 2.37,…
#> $ whc_in_ft              <dbl> 1.01, 1.08, 2.77, 1.93, 1.28, 2.25, 0.84, 2.14,…
#> $ inorganic_c_percent    <dbl> NA, NA, NA, NA, 0.12, NA, NA, NA, NA, NA, NA, N…
```

Your data **must have the required columns below**. However, only the
columns in **bold** are required to have values. Put another way, your
data must have these column names, even if every row is blank.
Otherwise, your data will fail the [gate check](#gate-check). Required
values, uniqueness, and data types are then checked by the [error
checks](#error-checks).

#### Metadata columns (columns A–I: `year` through `longitude`)

- **`year <int>`** is used to select samples to be included in the
  report.

- **`sample_id <chr>`** must be unique throughout the dataset.

- `farm_name <chr>` is included at the top of the report. If blank, it
  is replaced with “Farm `producer_id`”.

- **`producer_id <chr>`** is used to select samples to be included in
  the report.

- **`field_id <chr>`** must be unique for each combination of `year` and
  `producer_id` (e.g., Producer A cannot have two “Field 01” entries in
  2023).

- `county <chr>` is used to group and summarize samples from the same
  county as the producer. Can be blank.

- `crop <chr>` is used to group and summarize samples from the same crop
  as the producer. Can be blank.

- `longitude <numeric>` and `latitude <numeric>` are used to map the
  producer’s sampled fields. Coordinates must be in decimal degrees
  using WGS 84 (aka EPSG:4326). If both are blank, the map will not be
  included. If you provide coordinates, they must be:

  - Within range: `latitude` between -90 and 90, `longitude` between
    -180 and 180.
  - Complete pairs: a sample cannot have a latitude without a longitude,
    or vice versa.

#### Measurement results (columns J–AO: `texture` through `na_mg_kg`)

- All measurement columns **except `texture`** must be numeric.
  Non-numeric values (e.g., `ND`, `<1`) will trigger a
  [warning](#warning-checks), be coerced to `NA`, and may be omitted
  from summaries, tables, and plots.

- `texture <chr>` is used in the “physical” measurement group table. It
  is optional if you provide soil texture fractions (see below), because
  {soils} [classifies the texture for you](#texture). The texture
  triangle plot is created from the percentage sand, silt, and clay
  measurement results, not from this column.

- `sand_percent <numeric>`, `silt_percent <numeric>`, and
  `clay_percent <numeric>` are the soil particle-size fractions used to
  classify texture and to make the texture triangle. Provide **at least
  two** of the three for each sample. See [Texture fractions](#texture)
  for the rules.

- Delete any columns for measurements not analyzed in your project.

- Add columns for any additional measurements you wish to include.

**Important:** Measurement column names in the `data` must match exactly
match the `column_name` values in the `data_dictionary`. Update
`data_dictionary` after adding or removing measurements.

### Data dictionary template

The data dictionary is used to group and order soil measurements, and to
nicely format labels in tables and plots. The example `data_dictionary`
contains [UTF-8](https://www.unicode.org/faq/utf_bom.html) encoded
superscripts, subscripts, and special characters.

**Glimpse at the example data dictionary**

``` r

dplyr::glimpse(data_dictionary)
#> Rows: 32
#> Columns: 4
#> $ measurement_group <chr> "Physical", "Physical", "Physical", "Physical", "Phy…
#> $ column_name       <chr> "texture", "sand_percent", "silt_percent", "clay_per…
#> $ abbr              <chr> "Texture", "Sand", "Silt", "Clay", "Bulk Density", "…
#> $ unit              <chr> NA, "%", "%", "%", "g/cm³", "%", "in/ft", "%", "mg/k…
```

Your data dictionary **must have the required columns below** for every
soil measurement included in your data.

- **`measurement_group <chr>`** determines how the soil measurements are
  grouped. The order in which these groups appear in the report is
  determined by the order they are listed within the data dictionary.
  Keep each group to **8 measurements or fewer**; larger groups result
  in squished figures and tables and trigger a
  [warning](#warning-checks).

- **`column_name <chr>`** is used to join the dictionary with your data.
  Must exactly match the column names of the soil measurements in your
  dataset. The order in which these measurements appear within their
  `measurement_group` is determined by the order they are listed within
  the data dictionary.

- **`abbr <chr>`** and **`unit <chr>`** are how soil measurements are
  labeled in tables with the abbreviation as the column header and unit
  as a secondary spanning header.

The `texture`, `sand_percent`, `silt_percent`, and `clay_percent` rows
are optional in the dictionary. If those columns are in your data but
not in your dictionary,
[`process_data()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/process_data.md)
adds them to the dictionary for you, in the same measurement group as
any texture rows you already have (or the first group if you have none).
If you want to control where they appear in the report, add the rows
yourself in the order and group them how you want.

If you save your dictionary as a `.csv`, make sure it is encoded as
UTF-8 so that special characters display correctly. In MS Excel, save it
as `CSV UTF-8 (Comma delimited) (*.csv)`. Excel `.xlsx` files do not
need this step.

![](../reference/figures/utf-8.png)

## Prepare your data

Getting your data and dictionary in the proper format to render the
report without errors will likely be the most difficult part of making
{soils} work for your project. {soils} includes a validation workflow
that checks your files up front and reports **every** problem it finds
at once, rather than stopping at the first failure. That way you can fix
everything in your spreadsheet in one pass.

Work through the `prepare-data.R` script in your project **before**
rendering reports. It has the following steps:

[TABLE]

If a step fails, the script stops with a message telling you which step
to fix. After correcting your file, rerun the script from step 3.

### Severity of issues

Each validation step returns a list containing your `data`, your
`data_dict`, a list of `issues`, and a `passed` flag.
[`format_issues()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/format_issues.md)
prints the issues in a readable form.

| Severity | Meaning                    | Blocks processing? |
|----------|----------------------------|--------------------|
| Error    | Must be fixed to continue. | Yes                |
| Warning  | Review recommended.        | No                 |

Validation passes when there are **no errors**. Warnings never cause
validation to fail, but read them carefully: they often point to typos
or data that will be changed silently.

### Review the issues file

When validation finds any errors or warnings, the script prints them to
the console and also saves an Excel file named
`soil-data-issues_<date>.xlsx` in your {soils} project `data` folder. It
highlights the errors and warnings so you can work through them
alongside your data.

![](../reference/figures/issues-data.png)

The spreadsheet also includes an “Issues” sheet with a table describing
the severity and the issue.

![](../reference/figures/issues-log.png)

### See the workflow in action

To demonstrate the workflow, the examples below run the same functions
as `prepare-data.R` on the built-in example data. They skip the reading
step by creating the input list directly:

``` r

input <- list(
  data = washi_data,
  data_dict = data_dictionary,
  source = "xlsx",
  file = "soils-data.xlsx"
)
```

When everything is in order, there are no issues and `passed` is `TRUE`:

``` r

gate <- check_input_structure(input)
gate$passed
#> [1] TRUE

checked <- run_all_checks(gate)
format_issues(checked$issues)
#> list()
checked$passed
#> [1] TRUE
```

### Gate check

The gate check is run on both the data and the dictionary. It fails if:

- the input is not a named list with `data` and `data_dict`, or either
  is not a dataframe,
- there are **duplicate column headers**,
- any **required columns** are missing (see [Data
  template](#data-template) and [Dictionary
  template](#dictionary-template)), or
- there are headers but **no rows**.

For example, remove the required `producer_id` column from the data:

``` r

bad_input <- input
bad_input$data <- dplyr::select(bad_input$data, -producer_id)

gate <- check_input_structure(bad_input)
format_issues(gate$issues)
#> ── ✖ Errors (must fix to continue) ─────────────────────────────────────────────
#> • Data is missing required columns: "producer_id"
gate$passed
#> [1] FALSE
```

Because `passed` is `FALSE`, the script stops here, and the independent
checks are not run. Add the missing column back (even if every value is
blank) and rerun the script.

### Error checks

Errors must be fixed before your data can be processed.
[`run_all_checks()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/run_all_checks.md)
reports all of the following in a single pass:

| Check | What it flags | How to fix |
|----|----|----|
| Missing values | Blank cells in required columns that cannot be blank (the **bold** columns in [Data template](#data-template)). | Fill in the missing values. |
| Duplicates | Repeated values where values must be unique, such as `sample_id`, or `field_id` within a `producer_id`. | Make the identifiers unique. |
| Data types | A column whose type doesn’t match what is expected, such as text in a numeric column. | Correct the values (e.g., remove stray text) so the column has one type. |
| Additional columns | No measurement columns beyond the required columns. | Add at least one soil measurement column. |
| Coordinates | Missing `latitude`/`longitude` columns, values outside the valid range, or only one of the pair provided. | Correct or blank out both values. |
| Texture fractions | Sand, silt, or clay values outside 0-100, or three fractions that don’t sum to 100 (plus or minus 1). | Correct the measurements. See [Texture fr ac tions](#texture). |

For example, duplicate a `sample_id` and enter an invalid latitude:

``` r

bad_input <- input
bad_input$data$sample_id[2] <- bad_input$data$sample_id[1]
bad_input$data$latitude[3] <- 470

checked_bad <- run_all_checks(check_input_structure(bad_input))
format_issues(checked_bad$issues)
#> ── ✖ Errors (must fix to continue) ─────────────────────────────────────────────
#> • Data has duplicate values:
#> • sample_id: "23-WUY05-01"
#> • latitude must be within -90 to 90.
#> • Affected samples:
#> • "22-ENR07-02"
checked_bad$passed
#> [1] FALSE
```

### Warning checks

Warnings don’t prevent processing, but they are worth reviewing.

| Check | What it flags | What to do |
|----|----|----|
| Columns not in the dictionary | A measurement column in your data that has no row in the dictionary. | Add it to the dictionary, or remove it from your data. |
| Dictionary entries not in the data | A `column_name` in the dictionary that has no matching column in your data. | Remove the dictionary row, or check for a typo in the column name. |
| Non-numeric values | Values in measurement columns that cannot be converted to numbers (e.g., `ND` or `<1`). The `texture` column is skipped. | These values will be converted to `NA`. Replace them if you want a number to be used. |
| Large measurement groups | A `measurement_group` containing more than 8 measurements. | Split the group so each has 8 or fewer measurements. |
| Texture fractions | Fewer than two fraction columns, non-numeric fraction columns, samples with too few fractions to classify, or samples with one missing fraction. | See [Texture frac ti ons](#texture). |

For example, add a `tillage` column to the data without documenting it
in the dictionary, remove `cec_meq_100g` from the data but leave it in
the dictionary, and enter a non-numeric value in `ph`:

``` r

warn_input <- input
warn_input$data$tillage <- "no-till"
warn_input$data <- dplyr::select(warn_input$data, -cec_meq_100g)
warn_input$data$total_c_percent <- as.character(warn_input$data$total_c_percent)
warn_input$data$total_c_percent[1] <- "<1"

checked_warn <- run_all_checks(check_input_structure(warn_input))
format_issues(checked_warn$issues)
#> ── ⚠ Warnings (review recommended) ─────────────────────────────────────────────
#> • Non-numeric values will be converted to NA (e.g., ND, <1).
#> • Measurement columns affected:
#> • total_c_percent (1 value)
#> • Columns in Data not documented in Data Dictionary: "tillage"
#> • Columns in Data Dictionary not found in Data: "cec_meq_100g"
checked_warn$passed
#> [1] TRUE
```

Here `passed` is still `TRUE` because there are no errors. Each warning
is worth a look:

- `tillage` is not in the dictionary. If you want to report it, add it
  to the dictionary; otherwise remove it from your data.
- `cec_meq_100g` is in the dictionary but not in the data. Either add
  the column back or delete the dictionary row.
- The `<1` in `total_c_percent` will be converted to `NA`.

> **Note:** Previously, a mismatch between the data and dictionary would
> stop the report from rendering with an error. Now these mismatches are
> warnings, so processing can continue even when columns are
> undocumented. Read the warnings so that you don’t accidentally leave
> something out of your report.

### Texture fractions

{soils} validates your sand, silt, and clay percentages and uses them to
classify each sample into a [USDA soil texture
class](https://www.nrcs.usda.gov/resources/education-and-teaching-materials/soil-texture-calculator).
This means you don’t need to look up texture classes yourself.
Validation needs a `sample_id` column and at least two of
`sand_percent`, `silt_percent`, and `clay_percent`.

**Errors** (must fix):

- Any fraction is below 0 or above 100.
- All three fractions are provided but don’t sum to 100 (±1, so 99 to
  101).
- Only two fraction columns are in the data, and they sum to more than
  100. 

**Warnings** (review):

- Fewer than two of the three fraction columns are in your data, so
  texture validation can’t run.
- A fraction column contains non-numeric values.
- A sample has exactly one missing fraction. It will be calculated as
  100 minus the sum of the other two.
- A sample has fewer than two fractions and no `texture` value, so it
  can’t be classified. It stays in the data with a blank texture.

How the classification treats your values:

- When a sample has at least two fractions, the texture class is
  **calculated from the fractions**, even if you entered a value in
  `texture`.
- A `texture` value you entered is kept only for samples that don’t have
  enough fractions to classify.

For example, remove one sand value and enter a clay value over 100:

``` r

tex_input <- input
tex_input$data$sand_percent[1] <- NA
tex_input$data$clay_percent[2] <- 110

checked_tex <- run_all_checks(check_input_structure(tex_input))
format_issues(checked_tex$issues)
#> ── ✖ Errors (must fix to continue) ─────────────────────────────────────────────
#> • Texture fractions must be between 0 and 100.
#> • Affected samples:
#> • "22-RHM05-02"
#> • Texture fractions must sum to 100 (+/- 1).
#> • Affected samples:
#> • "22-RHM05-02"
#> ── ⚠ Warnings (review recommended) ─────────────────────────────────────────────
#> 
#> • One texture fraction (sand_percent, silt_percent, or clay_percent) is missing
#>   and will be computed as 100 minus the sum of the other two.
#> • Affected samples:
#> • "23-WUY05-01"
checked_tex$passed
#> [1] FALSE
```

The missing sand value is a warning, since it can be calculated from
silt and clay. The clay value over 100 is an error that must be fixed.

### Process the data

Once validation passes,
[`process_data()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/process_data.md)
prepares the data for the report. It:

- converts `sample_id` and `field_id` to character,
- converts the measurement columns to numeric,
- completes a single missing sand, silt, or clay fraction and
  [classifies soil texture](#texture),
- adds `texture`, `sand_percent`, `silt_percent`, and `clay_percent`
  rows to the data dictionary if they are in your data but not in your
  dictionary,
- creates formatted labels and sets the order of measurement groups and
  measurements from the order in your data dictionary, and
- pivots the measurements into tidy long format joined with the data
  dictionary.

[`process_data()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/process_data.md)
will not run unless validation passed, and it takes the `language` of
your report (`"English"` or `"Spanish"`).

``` r

processed <- process_data(checked, language = "English")

names(processed)
#> [1] "results_wide" "results_long" "data_dict"
dplyr::glimpse(processed$results_long)
#> Rows: 3,010
#> Columns: 18
#> $ year              <int> 2023, 2022, 2022, 2022, 2023, 2022, 2023, 2022, 2023…
#> $ sample_id         <chr> "23-WUY05-01", "22-RHM05-02", "22-ENR07-02", "22-ZTD…
#> $ farm_name         <chr> "Farm 150", "Farm 085", "Farm 058", "Farm 061", "Far…
#> $ producer_id       <chr> "WUY05", "RHM05", "ENR07", "ZTD04", "WUY05", "BKG08"…
#> $ field_id          <chr> "Field 01", "Field 02", "Field 02", "Field 03", "Fie…
#> $ county            <chr> "County 9", "County 18", "County 11", "County 13", "…
#> $ crop              <chr> "Hay/Silage", "Green Manure", "Vegetable", "Herb", "…
#> $ longitude         <int> -119, -123, -122, -120, -119, -117, -118, -117, -123…
#> $ texture           <chr> "Clay Loam", "Sandy Loam", "Silt Loam", "Silt Loam",…
#> $ latitude          <int> 49, 47, 47, 46, 49, 47, 49, 47, 48, 48, 46, 47, 47, …
#> $ measurement       <chr> "sand_percent", "sand_percent", "sand_percent", "san…
#> $ value             <dbl> 44, 69, 11, 36, 64, 24, 80, 22, 62, 48, 80, 69, 40, …
#> $ measurement_group <chr> "Physical", "Physical", "Physical", "Physical", "Phy…
#> $ abbr              <fct> Sand, Sand, Sand, Sand, Sand, Sand, Sand, Sand, Sand…
#> $ unit              <chr> "%", "%", "%", "%", "%", "%", "%", "%", "%", "%", "%…
#> $ abbr_unit         <fct> Sand<br>%, Sand<br>%, Sand<br>%, Sand<br>%, Sand<br>…
#> $ group_order       <fct> 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1…
#> $ measurement_order <int> 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2…
```

It returns a list with three elements: `results_wide`, `results_long`,
and `data_dict`. The script saves this list as
`data/data-processed.rds`, which the report template loads. It also
saves a copy as `data/data-processed.xlsx` so you can check what will go
into the report.

## Your report

The report template, `01_producer-report.qmd`, no longer reads or
validates your original files. It loads the processed data saved by
`prepare-data.R`, so **run `prepare-data.R` before rendering**, and
rerun it any time your data or dictionary changes.

``` r

# Create data-processed.rds in prepare-data.R.
input <- readRDS("data/data-processed.rds")
results_wide <- input$results_wide
results_long <- input$results_long
dictionary <- input$data_dict
```

The only data-related edit in the report is in the YAML header. Choose a
`producer_id` and `year` combination that exists in your dataset:

``` yaml
# EDIT: Choose a valid producer_id/year combo that exists in your dataset.
params:
  producer_id: GEH01
  year: 2024
```

If the combination doesn’t exist in your data, the render stops and asks
you to update `params`.

Code you will need to change in the template is marked with the text
“`EDIT:`”. Find all edit markers in the RStudio project with `Ctrl` +
`Shift` + `F` to open the `Find in Files` wizard. The remaining edits
(logo, project name, subtitle, fonts, colors, and soil sampling depth)
are covered in the [**Customize &
write**](https://wa-department-of-agriculture.github.io/soils/dev/articles/customize.md)
tutorial.

**See the [troubleshooting
article](https://wa-department-of-agriculture.github.io/soils/dev/articles/troubleshoot.md)
for more help on debugging errors.**
