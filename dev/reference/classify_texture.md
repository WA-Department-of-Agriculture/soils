# Classify USDA soil texture from particle-size fractions

Validates soil particle-size fractions (`sand_percent`, `silt_percent`,
and `clay_percent`), completes missing values when possible, and assigns
a USDA soil texture class.

## Usage

``` r
classify_texture(df, validate = TRUE, output = c("cli", "ui"))
```

## Source

Thresholds for texture classification are based on the [USDA NRCS Soil
Texture
Calculator](https://www.nrcs.usda.gov/resources/education-and-teaching-materials/soil-texture-calculator).

## Arguments

- df:

  A data frame containing the columns `sample_id`, `sand_percent`,
  `silt_percent`, and `clay_percent`. An optional `texture` column can
  also be provided.

- validate:

  Logical. If `TRUE` (default), validation checks are run using
  [`check_texture_fractions()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_texture_fractions.md)
  before classification.

- output:

  Character. One of `"cli"` (default) or `"ui"`. Controls how validation
  issues are reported.

## Value

A data frame with a `texture` column containing USDA soil texture
classes when sufficient data are available.

## Details

`classify_texture()` applies the following validation rules and
assumptions:

- **Eligibility**

  - Each sample must contain values for at least two of `sand_percent`,
    `silt_percent`, and `clay_percent` to be eligible for fraction-based
    texture classification.

- **Errors** (cause validation to fail)

  - All fraction values must fall within the range 0–100.

  - Samples with all three fractions must sum to 100 with a ±1 tolerance
    (allowable range 99–101).

- **Warnings** (validation continues)

  - When exactly one fraction is missing, it is calculated as
    `100 - (sum of the other two)`.

  - Samples with fewer than two provided fractions **and no** provided
    `texture` do not have sufficient data for classification. These
    samples are retained and returned with an `NA` texture value.

- **Special cases** (no warning or error)

  - Samples with fewer than two provided fractions **and** a provided
    `texture` will preserve the texture without modification.

## Side Effects

When `validate = TRUE`, validation issues are formatted using
[`format_issues()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/format_issues.md).
Errors will stop execution in `"cli"` mode.

## Examples

``` r

# Three samples classified without error
df <- data.frame(
  sample_id = c("S1", "S2", "S3"),
  sand_percent = c(20, 45, 75),
  silt_percent = c(65, 35, 15),
  clay_percent = c(15, 20, 10)
)

classify_texture(df)
#>   sample_id    texture sand_percent silt_percent clay_percent
#> 1        S1  Silt Loam           20           65           15
#> 2        S2       Loam           45           35           20
#> 3        S3 Sandy Loam           75           15           10

# Error when any fraction is outside the allowable range (0–100)
df <- data.frame(
  sample_id = c("S1", "S2", "S3"),
  sand_percent = c(40, 0, 65),
  silt_percent = c(40, 55, 5),
  clay_percent = c(20, 110, 30)
)

try(classify_texture(df))
#> ── ✖ Errors (must fix to continue) ─────────────────────────────────────────────
#> • Texture fractions must be between 0 and 100.
#> • Affected samples:
#> • "S2"
#> • Texture fractions must sum to 100 (+/- 1).
#> • Affected samples:
#> • "S2"
#>   sample_id         texture sand_percent silt_percent clay_percent
#> 1        S1            Loam           40           40           20
#> 2        S2      Silty Clay            0           55          110
#> 3        S3 Sandy Clay Loam           65            5           30

# Error when fractions do not sum to 100 ±1 (range: 99–101)
df <- data.frame(
  sample_id = c("S1", "S2", "S3"),
  sand_percent = c(40, 0, 90),
  silt_percent = c(40, 55, 5),
  clay_percent = c(20, 45, 30)
)

try(classify_texture(df))
#> ── ✖ Errors (must fix to continue) ─────────────────────────────────────────────
#> • Texture fractions must sum to 100 (+/- 1).
#> • Affected samples:
#> • "S3"
#>   sample_id         texture sand_percent silt_percent clay_percent
#> 1        S1            Loam           40           40           20
#> 2        S2      Silty Clay            0           55           45
#> 3        S3 Sandy Clay Loam           90            5           30

# Warning: one fraction is missing (it will be calculated)
df <- data.frame(
  sample_id = c("S1", "S2", "S3"),
  sand_percent = c(NA, 60, 25),
  silt_percent = c(45, 10, 40),
  clay_percent = c(50, 30, 35)
)

classify_texture(df)
#> ── ⚠ Warnings (review recommended) ─────────────────────────────────────────────
#> • One texture fraction (sand_percent, silt_percent, or clay_percent) is missing
#>   and will be computed as 100 minus the sum of the other two.
#> • Affected samples:
#> • "S1"
#>   sample_id         texture sand_percent silt_percent clay_percent
#> 1        S1      Silty Clay            5           45           50
#> 2        S2 Sandy Clay Loam           60           10           30
#> 3        S3       Clay Loam           25           40           35

# Warning: insufficient data for one sample (texture remains NA)
df <- data.frame(
  sample_id = c("S1", "S2", "S3"),
  sand_percent = c(40, NA, 65),
  silt_percent = c(40, 55, 5),
  clay_percent = c(20, NA, 30)
)

classify_texture(df)
#> ── ⚠ Warnings (review recommended) ─────────────────────────────────────────────
#> • At least two texture fractions must be provided to classify texture class.
#> • Affected samples:
#> • "S2"
#>   sample_id         texture sand_percent silt_percent clay_percent
#> 1        S1            Loam           40           40           20
#> 2        S2            <NA>           NA           55           NA
#> 3        S3 Sandy Clay Loam           65            5           30

# No fractions provided, but texture is supplied (preserved)
df <- data.frame(
  sample_id = c("S1", "S2"),
  sand_percent = c(NA, NA),
  silt_percent = c(NA, NA),
  clay_percent = c(NA, NA),
  texture = c("Loam", "Sandy loam")
)

classify_texture(df)
#> ! Insufficient data to classify soil texture.
#>   sample_id sand_percent silt_percent clay_percent    texture
#> 1        S1           NA           NA           NA       Loam
#> 2        S2           NA           NA           NA Sandy loam
```
