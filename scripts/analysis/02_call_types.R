library(tidyverse)

merged <- read_csv(
  "data/clean/merged.csv",
)

call_types <- merged |>
  group_by(call_type) |>
  summarise(
    no_usual_care_cor = cor(
      no_usual_care, call_rate, method = "spearman"
    ),
    zip_count = sum(total_calls > 0),
    total_calls = sum(total_calls)
  )

call_types |>
  filter(total_calls >= 1000) |>
  ggplot(aes(
    x = reorder(call_type, no_usual_care_cor),
    y = no_usual_care_cor
  )) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Lack of Usual Care and EMS Utilization by Call Type",
    x = "EMS Call Type",
    y = "Spearman Correlation"
  )
