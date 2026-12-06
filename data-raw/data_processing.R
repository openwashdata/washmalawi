# Description ------------------------------------------------------------------
# R script to process uploaded raw data into a tidy, analysis-ready data frame
#
# This script reads the SDG Household Level Survey data for Malawi and performs
# basic data cleaning before exporting to multiple formats (.rda, .csv, .xlsx)
#
# Data protection: the raw file in this repository is a reduced file. The
# household coordinates were removed and the submission timestamp was cut to
# the month before the file was added here. The file with the precise values
# is not part of this repository. The steps below apply the same reduction
# again, so that a raw file with more detail can never reach the package data.

# Load packages ----------------------------------------------------------------
## Run the following code in console if you don't have the packages
## install.packages(c("usethis", "fs", "here", "readr", "dplyr", "openxlsx"))
library(usethis)
library(fs)
library(here)
library(readr)
library(dplyr)
library(openxlsx)

# Load Data --------------------------------------------------------------------
data_in <- readr::read_csv(
  "data-raw/SDG Household Level Survey.csv",
  col_types = readr::cols(
    water_collection_time_mins = readr::col_double(),
    time_not_known = readr::col_logical(),
    water_insufficiency_30days_not_known = readr::col_logical(),
    .default = readr::col_character()
  )
)

# Tidy data --------------------------------------------------------------------
# Data protection step 1: no household coordinates in the package data
washmalawi <- data_in |>
  select(-any_of(c("latitude", "longitude")))

# Data protection step 2: submission date at month precision ("YYYY-MM")
washmalawi <- washmalawi |>
  mutate(date_submitted = substr(date_submitted, 1, 7))

stopifnot(
  !any(c("latitude", "longitude") %in% names(washmalawi)),
  all(grepl("^[0-9]{4}-[0-9]{2}$", washmalawi$date_submitted)),
  nrow(washmalawi) == 23112
)

# Export Data ------------------------------------------------------------------
usethis::use_data(washmalawi, overwrite = TRUE)
fs::dir_create(here::here("inst", "extdata"))
readr::write_csv(washmalawi,
                 here::here("inst", "extdata", paste0("washmalawi", ".csv")))
openxlsx::write.xlsx(washmalawi,
                     here::here("inst", "extdata", paste0("washmalawi",
                                                          ".xlsx")))
