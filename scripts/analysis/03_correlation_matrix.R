library(tidyverse)
library(corrplot)

merged <- read_csv("data/clean/merged.csv",
                   col_types = cols(zipcode = col_character()))

overall <- merged |>
  group_by(zipcode) |>
  summarise(
    total_calls = sum(total_calls),
    population = first(population),
    no_usual_care = first(no_usual_care),
    poverty_rate = first(poverty_rate),
    uninsured_rate = first(uninsured_rate),
    disability_rate = first(disability_rate),
    pct_under_18 = first(pct_under_18),
    pct_65_plus = first(pct_65_plus),
    population_density = first(population_density)
  ) |>
  mutate(call_rate = total_calls / population * 1000)

correlation_matrix <- overall |>
  select(
    call_rate,
    no_usual_care,
    poverty_rate,
    uninsured_rate,
    disability_rate,
    pct_under_18,
    pct_65_plus,
    population_density
  ) |>
  cor(method = "spearman")

corrplot(
  correlation_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45,
  number.digits = 2
)
