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

ggplot(overall, aes(x = poverty_rate, y = no_usual_care)) +
  geom_point() +
  geom_smooth(method = "loess", se = FALSE, color = "blue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(
    x = "Poverty Rate (%)",
    y = "Adults Without a Usual Source of Care (%)"
  )

ggplot(overall, aes(x = poverty_rate, y = call_rate)) +
  geom_point() +
  geom_smooth(method = "loess", se = FALSE, color = "blue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(
    x = "Poverty Rate (%)",
    y = "EMS Incidents per 1,000 Residents"
  )

ggplot(overall, aes(x = pct_65_plus, y = no_usual_care)) +
  geom_point() +
  geom_smooth(method = "loess", se = FALSE, color = "blue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(
    x = "Residents Aged 65+ (%)",
    y = "Adults Without a Usual Source of Care (%)"
  )

ggplot(overall, aes(x = pct_65_plus, y = call_rate)) +
  geom_point() +
  geom_smooth(method = "loess", se = FALSE, color = "blue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(
    x = "Residents Aged 65+ (%)",
    y = "EMS Incidents per 1,000 Residents"
  )
