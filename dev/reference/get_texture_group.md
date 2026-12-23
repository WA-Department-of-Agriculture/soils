# Get the texture measurement group

Identifies the measurement group containing texture-related measurements
in a soil health dictionary. Texture-related measurements include
`texture`, `sand_percent`, `silt_percent`, and `clay_percent`.

## Usage

``` r
get_texture_group(dictionary)
```

## Arguments

- dictionary:

  A data frame containing the soil measurement dictionary. Must include
  `measurement_group` and `column_name` columns.

## Value

A character string containing the name of the measurement group
associated with texture measurements, or a fallback measurement group if
no texture measurements exist. Returns `NULL` if no measurement groups
are available.

## Details

If no texture-related measurements exist in the dictionary, the first
measurement group in the dictionary is returned as a fallback. If the
dictionary is empty, `NULL` is returned.

## Examples

``` r
dictionary <- data.frame(
  measurement_group = c(
    "Physical",
    "Physical",
    "Biological"
  ),
  column_name = c(
    "sand_percent",
    "clay_percent",
    "soil_respiration"
  ),
  stringsAsFactors = FALSE
)

get_texture_group(dictionary)
#> [1] "Physical"
```
