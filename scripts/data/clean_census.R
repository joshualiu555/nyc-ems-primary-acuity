library(tidyverse)
library(tidycensus)
library(tigris)

census <- get_acs(
  geography = "zcta",
  variables = c(
    population = "S0101_C01_001",
    pct_under_18 = "S0101_C02_022",
    pct_65_plus = "S0101_C02_030",
    poverty_rate = "S1701_C03_001",
    uninsured_rate = "S2701_C05_001",
    disability_rate = "S1810_C03_001"
  ),
  year = 2024,
  survey = "acs5",
  output = "wide"
)

options(tigris_use_cache = TRUE)
land <- zctas(year = 2024, cb = FALSE) |>
  sf::st_drop_geometry() |>
  select(GEOID = GEOID20, ALAND = ALAND20)

census <- census |>
  left_join(land, by = "GEOID") |>
  select(-ends_with("M", ignore.case = FALSE)) |>
  rename_with(
    ~ str_remove(.x, "E$"),
    ends_with("E", ignore.case = FALSE) & !any_of("NAME")
  ) |>
  mutate(population_density = population / (ALAND / 1000000)) |>
  rename(zipcode = GEOID) |>
  select(-NAME, -ALAND)

write_csv(census, "data/clean/census.csv")
