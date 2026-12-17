# Fixtures ---------------------------------------------------------------------

make_dict <- function() {
  # Groups are deliberately non-alphabetical and interleaved
  data.frame(
    measurement_group = c("Physical", "Chemical", "Physical", "Biological"),
    column_name = c("bulk_density", "ph", "wsa_percent", "om_percent"),
    abbr = c("BD", "pH", "WSA", "OM"),
    unit = c("", NA, "%", "%")
  )
}

make_data <- function() {
  data.frame(
    sample_id = c(1, 2),
    field_id = c(10, 20),
    longitude = c(-122.4, -122.5),
    latitude = c(47.2, 47.3),
    om_percent = c("3", "4"),
    ph = c("6.5", "7"),
    bulk_density = c("1.1", "1.3"),
    wsa_percent = c("40", NA),
    clay_percent = c(20, 20),
    silt_percent = c(40, 40),
    sand_percent = c(40, 40)
  )
}

make_input <- function(data = make_data(), data_dict = make_dict(),
                       passed = TRUE) {
  list(data = data, data_dict = data_dict, passed = passed)
}

# Replace the helpers for the duration of the calling test
local_stub_helpers <- function(env = parent.frame()) {
  testthat::local_mocked_bindings(
    convert_to_numeric = function(data, data_dict, ...) {
      cols <- intersect(data_dict$column_name, names(data))
      data[cols] <- lapply(data[cols], as.numeric)
      data
    },
    classify_texture = function(df, ...) {
      df$texture <- rep("Loam", nrow(df))
      df
    },
    sync_dictionary_texture = function(data, data_dict, ...) data_dict,
    .package = "soils",
    .env = env
  )
}

# Input validation -------------------------------------------------------------

test_that("errors when data or data_dict is missing", {
  expect_error(
    process_data(list(data_dict = make_dict(), passed = TRUE)),
    "must\\s+be\\s+a\\s+named\\s+list"
  )
  expect_error(
    process_data(list(data = make_data(), passed = TRUE)),
    "must\\s+be\\s+a\\s+named\\s+list"
  )
  expect_error(process_data(list()), "must\\s+be\\s+a\\s+named\\s+list")
})

test_that("errors when validation failed or was never run", {
  expect_error(
    process_data(make_input(passed = FALSE)),
    "has\\s+not\\s+passed\\s+validation"
  )
  expect_error(
    process_data(list(data = make_data(), data_dict = make_dict())),
    "has\\s+not\\s+passed\\s+validation"
  )
})

test_that("rejects unsupported languages", {
  expect_error(process_data(make_input(), language = "French"), "language")
  expect_error(process_data(make_input(), language = "english"), "language")
})

test_that("passes language to sync_dictionary_texture()", {
  local_stub_helpers()
  seen <- character()
  local_mocked_bindings(
    sync_dictionary_texture = function(data, data_dict, language) {
      seen <<- c(seen, language)
      data_dict
    },
    .package = "soils"
  )

  process_data(make_input())
  process_data(make_input(), language = "Spanish")

  expect_equal(seen, c("English", "Spanish"))
})

# Wide results -----------------------------------------------------------------

test_that("returns the three documented elements", {
  local_stub_helpers()
  result <- process_data(make_input())

  expect_named(result, c("results_wide", "results_long", "data_dict"))
  for (element in result) expect_s3_class(element, "data.frame")
})

test_that("converts IDs to character and measurements to numeric", {
  local_stub_helpers()
  wide <- process_data(make_input())$results_wide

  expect_identical(wide$sample_id, c("1", "2"))
  expect_identical(wide$field_id, c("10", "20"))
  expect_type(wide$ph, "double")
  expect_type(wide$om_percent, "double")
})

test_that("moves texture columns directly after longitude", {
  local_stub_helpers()
  wide <- process_data(make_input())$results_wide
  start <- match("longitude", names(wide))

  expect_equal(
    names(wide)[start + 1:4],
    c("texture", "sand_percent", "silt_percent", "clay_percent")
  )
})

test_that("errors when longitude is missing", {
  local_stub_helpers()
  data <- make_data()
  data$longitude <- NULL

  expect_error(process_data(make_input(data = data)), "longitude")
})

# Data dictionary --------------------------------------------------------------

test_that("abbr_unit includes the unit only when there is one", {
  local_stub_helpers()
  dict <- process_data(make_input())$data_dict

  expect_equal(
    as.character(dict$abbr_unit),
    c("BD", "pH", "WSA<br>%", "OM<br>%")
  )
})

test_that("group and measurement order follow the dictionary", {
  local_stub_helpers()
  dict <- process_data(make_input())$data_dict

  expect_equal(dict$group_order, c(1, 2, 1, 3))
  expect_equal(dict$measurement_order, c(1, 1, 2, 1))
})

# Long results -----------------------------------------------------------------

test_that("pivots to long format, sorted, without missing values", {
  local_stub_helpers()
  long <- process_data(make_input())$results_long

  expect_equal(
    long$measurement,
    c("bulk_density", "bulk_density", "wsa_percent",
      "ph", "ph", "om_percent", "om_percent")
  )
  expect_equal(long$sample_id, c("1", "2", "1", "1", "2", "1", "2"))
  expect_equal(long$value, c(1.1, 1.3, 40, 6.5, 7, 3, 4))
})

test_that("factor levels follow dictionary order", {
  local_stub_helpers()
  long <- process_data(make_input())$results_long

  expect_equal(levels(long$group_order), c("1", "2", "3"))
  expect_equal(levels(long$abbr), c("BD", "pH", "WSA", "OM"))
  expect_equal(levels(long$abbr_unit), c("BD", "pH", "WSA<br>%", "OM<br>%"))
})

test_that("does not pivot texture, even if it is in the dictionary", {
  local_stub_helpers()
  dict <- rbind(
    make_dict(),
    data.frame(
      measurement_group = "Physical", column_name = "texture",
      abbr = "Texture", unit = ""
    )
  )
  long <- process_data(make_input(data_dict = dict))$results_long

  expect_false("texture" %in% long$measurement)
  expect_true(all(long$texture == "Loam"))
})

test_that("ignores dictionary rows that have no matching data column", {
  local_stub_helpers()
  data <- make_data()
  data$om_percent <- NULL
  long <- process_data(make_input(data = data))$results_long

  expect_false("om_percent" %in% long$measurement)
  expect_equal(nrow(long), 5)
})

# Integration ------------------------------------------------------------------

test_that("runs with the real helpers on the example data", {
  input <- make_input(
    data = washi_data,
    data_dict = data_dictionary
  )

  result <- suppressWarnings(process_data(input))

  expect_equal(nrow(result$results_wide), nrow(washi_data))
  expect_gt(nrow(result$results_long), 0)
  expect_type(result$results_long$value, "double")
  expect_false(anyNA(result$results_long$value))
})
