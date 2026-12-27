library(tidyverse)

ems <- read_csv(
  "data/clean/ems.csv", 
  col_types = cols(zipcode = col_character())
  )

census <- read_csv(
  "data/clean/census.csv", 
  col_types = cols(zipcode = col_character())
  )

primary_care <- read_csv(
  "data/clean/primary_care.csv", 
  col_types = cols(zipcode = col_character())
  )

merged <- ems |>
  complete(zipcode, final_call_type, fill = list(total_calls = 0)) |>
  left_join(census, by = "zipcode") |>
  left_join(primary_care, by = "zipcode") |>
  drop_na() |>
  filter(population > 0) |> 
  mutate(call_rate = total_calls / population * 1000)

write_csv(merged, "data/clean/merged.csv")
