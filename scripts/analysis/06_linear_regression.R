library(tidyverse)

merged <- read_csv(
  "data/clean/merged.csv",
)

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

usual_model_1 <- lm(
  call_rate ~ no_usual_care, data = overall
)

usual_model_2 <- lm(
  call_rate ~ no_usual_care + poverty_rate, data = overall
)

usual_model_3 <- lm(
  call_rate ~ no_usual_care + pct_65_plus, data = overall
)

usual_model_4 <- lm(
  call_rate ~ no_usual_care + poverty_rate + pct_65_plus,
  data = overall
)

summary(usual_model_1)
summary(usual_model_2)
summary(usual_model_3)
summary(usual_model_4)
