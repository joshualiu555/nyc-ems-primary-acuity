library(tidyverse)

ems <- read_csv("data/clean/ems.csv")
primary_care <- read_csv("data/clean/primary_care.csv")
census <- read_csv("data/clean/census.csv")

ems <- ems |>
  mutate(zipcode = as.character(zipcode))

primary_care <- primary_care |>
  rename(zipcode = `ZIP Code`) |>
  mutate(zipcode = as.character(zipcode))

census <- census |>
  mutate(zipcode = as.character(zipcode))

merged <- ems |>
  left_join(primary_care, by = "zipcode") |>
  left_join(census, by = "zipcode") 

merged <- merged |>
  filter(
    !is.na(population),
    population > 0,
    !zipcode %in% c("10152", "11430")
  ) |>
  mutate(physician_count = replace_na(physician_count, 0))

merged <- merged |>
  mutate(
    total_calls = high_acuity + low_acuity,
    physician_rate = physician_count / population * 1000,
    high_acuity_rate = high_acuity / population * 1000,
    low_acuity_rate = low_acuity / population * 1000,
    total_ems_rate = total_calls / population * 1000
  )

write_csv(merged, "data/clean/merged.csv")
