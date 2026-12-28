library(tidyverse)

merged <- read_csv("data/clean/merged.csv")

overall <- merged |>
  group_by(zipcode) |>
  summarise(
    total_calls = sum(total_calls),
    population = first(population),
    no_usual_care = first(no_usual_care),
    poverty_rate = first(poverty_rate),
    pct_65_plus = first(pct_65_plus)
  ) |>
  mutate(call_rate = total_calls / population * 1000)

model_full <- lm(
  call_rate ~ no_usual_care + poverty_rate + pct_65_plus,
  data = overall
)

model_sensitivity <- lm(
  call_rate ~ no_usual_care + poverty_rate + pct_65_plus,
  data = overall |> filter(zipcode != 10018)
)

summary(model_full)
summary(model_sensitivity)
