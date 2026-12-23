# Check if gate validation passed

Determines whether the result of
[`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md)
is valid data or a list of issues.

## Usage

``` r
is_gate_pass(gate_result)
```

## Arguments

- gate_result:

  Output from
  [`check_input_structure()`](https://wa-department-of-agriculture.github.io/soils/dev/reference/check_input_structure.md).

## Value

Logical. `TRUE` if valid data is returned, `FALSE` otherwise.
