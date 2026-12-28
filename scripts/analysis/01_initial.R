library(tidyverse)

merged <- read_csv(
  "data/clean/merged.csv",
)

overall <- merged |>
  group_by(zipcode) |>
  summarise(
    total_calls = sum(total_calls),
    population = first(population),
    no_usual_care = first(no_usual_care)
  ) |>
  mutate(call_rate = total_calls / population * 1000)

cor(
  overall$no_usual_care,
  overall$call_rate,
  method = "spearman"
)

ggplot(overall, aes(x = no_usual_care, y = call_rate)) +
  geom_point() +
  geom_smooth(method = "loess", se = FALSE) + 
  labs(
    title = "Lack of Usual Care and EMS Utilization",
    x = "Adults Without a Usual Source of Care (%)",
    y = "EMS Incidents per 1,000 Residents"
  ) 
