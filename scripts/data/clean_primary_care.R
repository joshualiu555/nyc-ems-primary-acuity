library(tidyverse)

primary_care <- read_csv(
  "data/raw/primary_care.csv",
  col_types = cols(ZCTA5CE20 = col_character())
) |>
  select(
    zipcode = ZCTA5CE20,
    delayed_care = peradultdelayedcare,
    no_usual_care = peradultnousualsourcecare
  ) |>
  arrange(zipcode)

write_csv(primary_care, "data/clean/primary_care.csv")
