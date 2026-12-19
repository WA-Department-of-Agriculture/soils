# Fixtures ---------------------------------------------------------------------

make_data <- function() {
  washi_data
}

make_dict <- function() {
  data_dictionary
}

make_x <- function(data = make_data(), data_dict = make_dict()) {
  list(data = data, data_dict = data_dict)
}

# All messages as one plain string
text_of <- function(issues) {
  text <- unlist(lapply(issues, function(i) i$message))
  gsub("\\s+", " ", paste(cli::ansi_strip(text), collapse = " "))
}

severities <- function(issues) {
  vapply(issues, function(i) i$severity, character(1))
}

# Utilities --------------------------------------------------------------------

test_that("new_issue() builds an issue and validates severity", {
  expect_equal(
    new_issue("warning", "careful"),
    list(severity = "warning", message = "careful")
  )
  expect_equal(new_issue(message = "x")$severity, "error")
  expect_error(new_issue("info", "x"), "severity")
})

test_that("format_issues() returns an empty list unchanged", {
  expect_silent(result <- format_issues(list()))
  expect_equal(result, list())
})

test_that("format_issues('cli') prints both sections and returns invisibly", {
  issues <- list(
    new_issue("warning", "a warning"),
    new_issue("error", "an error")
  )
  messages <- capture_messages(result <- withVisible(format_issues(issues)))
  output <- paste(cli::ansi_strip(messages), collapse = "")

  expect_match(output, "Errors.*an error.*Warnings.*a warning")
  expect_false(result$visible)
  expect_identical(result$value, issues)
})

test_that("format_issues('ui') strips ANSI codes", {
  issues <- list(new_issue("error", "\033[31mred\033[39m"))

  expect_equal(format_issues(issues, "ui")[[1]]$message, "red")
})

test_that("split_issues() separates by severity", {
  error <- new_issue("error", "e")
  warning <- new_issue("warning", "w")
  result <- split_issues(list(error, warning, error))

  expect_equal(result$errors, list(error, error))
  expect_equal(result$warnings, list(warning))
})

# Gate checks ------------------------------------------------------------------

test_that("check_input_structure() passes valid input and keeps metadata", {
  input <- c(make_x(), list(source = "csv", file = "lab.csv"))
  result <- check_input_structure(input)

  expect_true(result$passed)
  expect_length(result$issues, 0)
  expect_equal(result$source, "csv")
  expect_equal(result$file, "lab.csv")
})

test_that("check_input_structure() rejects missing or non-data-frame input", {
  missing_dict <- check_input_structure(list(data = make_data()))
  expect_false(missing_dict$passed)
  expect_match(text_of(missing_dict$issues), "must be a named list")

  neither <- check_input_structure(list(data = "a", data_dict = "b"))
  expect_false(neither$passed)
  expect_match(text_of(neither$issues), "must be dataframes")
})

test_that("check_input_structure() reports each structural problem", {
  data <- make_data()
  names(data)[7] <- "year"
  expect_match(
    text_of(check_input_structure(make_x(data = data))$issues),
    "duplicate column headers.*year"
  )

  data <- make_data()
  data$sample_id <- NULL
  expect_match(
    text_of(check_input_structure(make_x(data = data))$issues),
    "missing required columns.*sample_id"
  )

  result <- check_input_structure(make_x(data_dict = make_dict()[0, ]))
  expect_false(result$passed)
  expect_match(text_of(result$issues),
               "Data Dictionary contains headers but no rows")
})

test_that("is_gate_pass() is FALSE when the gate failed", {
  expect_false(is_gate_pass(c(make_x(), list(passed = FALSE))))
})

# Error checks -----------------------------------------------------------------

test_that("list-based checks report malformed input", {
  for (fn in list(
    check_uniqueness,
    check_data_types,
    check_missing_values
  )) {
    issues <- fn(list(data = make_data()))
    expect_equal(severities(issues), "error")
    expect_match(text_of(issues), "Input must be a list")
  }
})

test_that("valid input has no uniqueness, type, or missing-value issues", {
  expect_length(check_uniqueness(make_x()), 0)
  expect_length(check_data_types(make_x()), 0)
  expect_length(check_missing_values(make_x()), 0)
})

test_that("check_uniqueness() finds global and grouped duplicates", {
  data <- make_data()
  data$sample_id <- c("s1", "s1")
  data$field_id <- c("f1", "f1")
  issues <- check_uniqueness(make_x(data = data))

  expect_equal(severities(issues), "error")
  expect_match(text_of(issues), "sample_id.*s1")
  expect_match(text_of(issues), "field_id.*within year and producer_id.*f1")
})

test_that("check_uniqueness() allows repeat field_id across years", {
  data <- data.frame(
    year = c(2022, 2023),
    producer_id = c("p1", "p1"),
    field_id = c("f1", "f1")
  )
  expect_length(check_uniqueness(make_x(data = data)), 0)
})

test_that("check_data_types() reports mismatches", {
  data <- make_data()
  data$year <- c("2025", "2026")
  issues <- check_data_types(make_x(data = data))

  expect_equal(severities(issues), "error")
  expect_match(text_of(issues), "year \\(expected numeric, found character\\)")
})

test_that("check_data_types() ignores entirely empty columns", {
  data <- make_data()
  data$latitude <- c(NA, NA)

  expect_length(check_data_types(make_x(data = data)), 0)
})

test_that("check_data_types() accepts factors as character", {
  data <- make_data()
  data$producer_id <- factor(data$producer_id)

  expect_length(check_data_types(make_x(data = data)), 0)
})

test_that("check_missing_values() counts NAs only where not allowed", {
  data <- make_data()
  data <- dplyr::slice_head(data, n = 2)
  data$year <- c(NA_integer_, NA_integer_)
  data$farm_name <- c(NA_character_, "farm1")
  issues <- check_missing_values(make_x(data = data))

  expect_equal(severities(issues), "error")
  expect_match(text_of(issues), "year: 2 missing values")
  expect_no_match(text_of(issues), "farm_name")
})

test_that("check_additional_columns() needs at least one measurement", {
  expect_length(check_additional_columns(make_data()), 0)

  issues <- check_additional_columns(make_data()[1:6])
  expect_equal(severities(issues), "error")
  expect_match(text_of(issues), "no columns beyond")
})

# Coordinates ------------------------------------------------------------------

test_that("check_coordinates() requires both columns", {
  issues <- check_coordinates(data.frame(latitude = 47))

  expect_equal(severities(issues), "error")
  expect_match(text_of(issues), "Missing coordinate columns.*longitude")
})

test_that("check_coordinates() accepts boundaries and all-NA coordinates", {
  expect_length(
    check_coordinates(
      data.frame(latitude = c(-90, 90), longitude = c(-180, 180))
    ),
    0
  )
  expect_length(
    check_coordinates(data.frame(latitude = NA, longitude = NA)),
    0
  )
})

test_that("check_coordinates() identifies affected samples", {
  data <- data.frame(
    sample_id = c("lat_bad", "lon_bad", "half", "fine"),
    latitude = c(91, 47, 47, 47),
    longitude = c(-122, 181, NA, -122)
  )
  issues <- check_coordinates(data)

  expect_length(issues, 3)
  expect_match(text_of(issues[1]), "latitude must be within.*lat_bad")
  expect_match(text_of(issues[2]), "longitude must be within.*lon_bad")
  expect_match(text_of(issues[3]), "Incomplete coordinate pair.*half")
  expect_no_match(text_of(issues), "fine")
})

test_that("check_coordinates() falls back to row numbers", {
  data <- data.frame(latitude = c(47, 100), longitude = c(-122, -122))

  expect_match(text_of(check_coordinates(data)), "Affected samples: 2")
})

# Warning checks ---------------------------------------------------------------

test_that("check_dict_mismatch() warns in both directions", {
  dict <- make_dict()
  dict <- dict |>
    dplyr::slice(-dplyr::n()) |>
    dplyr::bind_rows(data.frame(column_name = "fake_measurement"))
  issues <- check_dict_mismatch(make_data(), dict)

  expect_equal(severities(issues), c("warning", "warning"))
  expect_match(text_of(issues[1]), "not documented.")
  expect_match(text_of(issues[2]), "not found in Data.")
})

test_that("check_numeric_conversion() counts values that would become NA", {
  data <- data.frame(om = c("ND", "<1", "3", NA), texture = "Loam")
  dict <- data.frame(column_name = c("om", "texture", "absent"))
  issues <- check_numeric_conversion(data, dict)

  expect_equal(severities(issues), "warning")
  expect_match(text_of(issues), "om \\(2 values\\)")
  expect_no_match(text_of(issues), "texture|absent")
})

test_that("check_numeric_conversion() is silent for numeric text", {
  issues <- check_numeric_conversion(
    data.frame(om_percent = c("1.5", NA)), make_dict()
  )

  expect_length(issues, 0)
})

test_that("check_large_measurement_groups() warns above 8 measurements", {
  dict <- function(n) {
    data.frame(measurement_group = "Bio", column_name = paste0("m", seq_len(n)))
  }

  expect_length(check_large_measurement_groups(dict(8)), 0)
  expect_length(
    check_large_measurement_groups(rbind(dict(8), dict(8))), 0
  )

  issues <- check_large_measurement_groups(dict(9))
  expect_equal(severities(issues), "warning")
  expect_match(text_of(issues), "Bio \\(9 measurements\\)")
})

# run_all_checks() -------------------------------------------------------------

# Replace every check so that only the aggregation logic is tested
local_stub_checks <- function(found = list(), env = parent.frame()) {
  none <- function(...) list()
  local_mocked_bindings(
    check_missing_values = function(...) found,
    check_uniqueness = function(...) found,
    check_data_types = none,
    check_numeric_conversion = none,
    check_additional_columns = none,
    check_dict_mismatch = none,
    check_texture_fractions = none,
    check_coordinates = none,
    check_large_measurement_groups = none,
    .package = "soils",
    .env = env
  )
}

test_that("run_all_checks() requires data and data_dict", {
  expect_error(run_all_checks(list(data = make_data())),
               "must\\s+be\\s+a\\s+named\\s+list")
})

test_that("run_all_checks() removes duplicates and fails on errors", {
  error <- list(severity = "error", message = "bad")
  local_stub_checks(list(error))
  result <- run_all_checks(c(make_x(), list(source = "excel", file = "a.xlsx")))

  expect_equal(result$issues, list(error))
  expect_false(result$passed)
  expect_equal(result$source, "excel")
  expect_equal(result$file, "a.xlsx")
})

test_that("run_all_checks() passes when there are only warnings", {
  local_stub_checks(list(list(severity = "warning", message = "hmm")))

  expect_true(run_all_checks(make_x())$passed)
})

# Integration ------------------------------------------------------------------

test_that("the packaged example data passes validation", {
  gate <- check_input_structure(
    list(data = soils::washi_data, data_dict = soils::data_dictionary)
  )
  expect_true(gate$passed, info = text_of(gate$issues))

  result <- run_all_checks(gate)
  expect_true(result$passed, info = text_of(result$issues))
})
