library(tidyverse)

ems <- read_csv(
  paste0(
    "https://data.cityofnewyork.us/resource/76xm-jjuj.csv",
    "?$select=", URLencode(
      "zipcode, final_call_type, count(*) as total_calls",
      reserved = TRUE
    ),
    "&$where=", URLencode(
      "incident_datetime >= '2024-01-01T00:00:00' AND incident_datetime < '2025-01-01T00:00:00'",
      reserved = TRUE
    ),
    "&$group=zipcode,final_call_type",
    "&$limit=50000"
  ),
  col_types = cols(zipcode = col_character())
)

ems <- ems |>
  filter(
    !is.na(zipcode),
    !is.na(final_call_type),
    str_detect(zipcode, "^[0-9]{5}$")
  ) |> 
  arrange(zipcode, final_call_type) |> 
  rename(call_type = final_call_type)

write_csv(ems, "data/clean/ems.csv")
