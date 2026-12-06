test_that("washmalawi data loads correctly", {
  # Test that the dataset exists and can be loaded
  expect_true(exists("washmalawi"))
  
  # Test that it's a data frame (or tibble)
  expect_s3_class(washmalawi, "data.frame")
})

test_that("washmalawi has expected dimensions", {
  # Test number of rows
  expect_equal(nrow(washmalawi), 23112)
  
  # Test number of columns
  expect_equal(ncol(washmalawi), 25)
})

test_that("washmalawi has expected column names", {
  expected_names <- c(
    "date_submitted",
    "water_point_identification_method", "traditional_authority", 
    "district", "water_source_type", "water_source_location",
    "water_collection_time_mins", "time_not_known",
    "water_insufficiency_30days", "water_insufficiency_30days_not_known",
    "water_quality_tested", "bacteriological_test_done_at_location",
    "parameters_tested_methods", "chemical_quality_tested",
    "arsenic_tested_water", "fluoride_tested_water",
    "toilet_facility_type", "toilet_facility_shared",
    "waste_removed", "waste_treated", "waste_disposal",
    "handwash_available", "handwashing_water_presence",
    "handwashing_soap_presence", "handwashing_supplies_available"
  )
  
  expect_equal(names(washmalawi), expected_names)
})

test_that("washmalawi data types are correct", {
  # Test numeric columns
  expect_type(washmalawi$water_collection_time_mins, "double")
  
  # Test character columns
  expect_type(washmalawi$date_submitted, "character")
  expect_type(washmalawi$district, "character")
  expect_type(washmalawi$water_source_type, "character")
  
  # Test logical columns
  expect_type(washmalawi$time_not_known, "logical")
})

test_that("washmalawi holds no household coordinates", {
  expect_false(any(c("latitude", "longitude") %in% names(washmalawi)))
})

test_that("date_submitted is given at month precision", {
  expect_true(all(grepl("^[0-9]{4}-[0-9]{2}$", washmalawi$date_submitted)))
})
