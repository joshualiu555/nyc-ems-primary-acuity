library(tidyverse)

merged <- read_csv("data/clean/merged.csv") |>
  mutate(call_rate = total_calls / population * 1000)

results <- merged |>
  group_by(call_type) |>
  filter(sum(total_calls) >= 1000) |>
  group_modify(~ {
    model_1 <- lm(
      call_rate ~ no_usual_care, data = .x
    )
    
    model_2 <- lm(
      call_rate ~ no_usual_care + poverty_rate, data = .x
    )
    
    model_3 <- lm(
      call_rate ~ no_usual_care + pct_65_plus, data = .x
    )
    
    model_4 <- lm(
      call_rate ~ no_usual_care + poverty_rate + pct_65_plus,
      data = .x
    )
    
    tibble(
      unadjusted = coef(model_1)["no_usual_care"],
      poverty_adjusted = coef(model_2)["no_usual_care"],
      age_adjusted = coef(model_3)["no_usual_care"],
      fully_adjusted = coef(model_4)["no_usual_care"]
    )
  }) |>
  ungroup()

results <- results |>
  mutate(
    poverty_reduction =
      (unadjusted - poverty_adjusted) / unadjusted * 100,
    
    age_reduction =
      (unadjusted - age_adjusted) / unadjusted * 100,
    
    full_reduction =
      (unadjusted - fully_adjusted) / unadjusted * 100
  )

primary_care_types <- c(
  "ASTHMB", "HYPTN", "SEIZR", "STATEP",
  "RESPIR", "CARD", "CARDBR", "DIFFBR",
  "ABDPN", "SICK", "SICMIN", "SICPED"
)

results <- results |>
  mutate(
    category = if_else(
      call_type %in% primary_care_types,
      "Primary Care-Related",
      "Other"
    )
  )

ggplot(results, aes(
  x = unadjusted,
  y = fully_adjusted,
  color = category
)) +
  geom_point() +
  geom_abline(
    slope = 1,
    intercept = 0,
    color = "red",
    linetype = "dashed"
  ) +
  scale_color_manual(values = c(
    "Primary Care-Related" = "blue",
    "Other" = "orange"
  )) +
  labs(
    title = "Regression Coefficients Before and After Adjustment",
    x = "Unadjusted Coefficient",
    y = "Fully Adjusted Coefficient",
    color = "Emergency Category"
  )
