# Synchronize dictionary with texture measurements

Adds missing `texture` and soil particle-size fraction columns created
by
[`classify_texture()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/classify_texture.md)
to a soil measurement dictionary.

## Usage

``` r
sync_dictionary_texture(data, dictionary, language = c("English", "Spanish"))
```

## Arguments

- data:

  data frame potentially containing `texture`, `sand_percent`,
  `silt_percent`, and `clay_percent`.

- dictionary:

  data frame with columns `measurement_group`, `column_name`, `abbr`,
  and `unit`.

- language:

  Either `"English"` or `"Spanish"`. Default `"English"`.

## Value

An updated dictionary with any missing texture-related rows added.
Returns the original dictionary unchanged if no texture rows need to be
inserted.

## Details

Texture-related measurements are inserted in the order: `texture`,
`sand_percent`, `silt_percent`, `clay_percent`.

The measurement group used for inserted rows is determined by
[`get_texture_group()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/get_texture_group.md).
If texture-related measurements already exist in the dictionary, their
measurement group is reused. Otherwise, the first measurement group in
the dictionary is used as a fallback.

Intended primarily for internal use but exported so it can be called in
report templates and custom workflows.

## Examples

``` r
data <- data.frame(
  texture = c("Loam", "Clay loam"),
  sand_percent = c(40, 32),
  silt_percent = c(40, 38),
  clay_percent = c(20, 30),
  pH = c(7.4, 6.8)
)

dictionary <- data.frame(
  measurement_group = c("Physical", "Physical", "Physical", "Chemical"),
  column_name = c("sand_percent", "silt_percent", "clay_percent", "pH"),
  abbr = c("Sand", "Silt", "Clay", "pH"),
  unit = c("%", "%", "%", ""),
  stringsAsFactors = FALSE
)

sync_dictionary_texture(data, dictionary)
#>   measurement_group  column_name    abbr unit
#> 1          Physical      texture Texture     
#> 2          Physical sand_percent    Sand    %
#> 3          Physical silt_percent    Silt    %
#> 4          Physical clay_percent    Clay    %
#> 5          Chemical           pH      pH     
```
