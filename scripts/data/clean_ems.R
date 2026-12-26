library("tidyverse")

ems <- read_csv(
  paste0(
    "https://data.cityofnewyork.us/resource/76xm-jjuj.csv",
    "?$select=", URLencode(
      "zipcode, final_severity_level_code, count(*) as total_calls",
      reserved = TRUE
    ),
    "&$where=", URLencode(
      "incident_datetime >= '2024-01-01T00:00:00' AND incident_datetime < '2025-01-01T00:00:00'",
      reserved = TRUE
    ),
    "&$group=zipcode,final_severity_level_code",
    "&$limit=5000"
  )
) |> 
  filter(
    !is.na(zipcode),
    str_detect(as.character(zipcode), "^[0-9]{5}$")
  ) |> 
  group_by(zipcode) |> 
  summarise(
    high_acuity = sum(
      total_calls[final_severity_level_code %in% 1:3]
    ),
    low_acuity = sum(
      total_calls[final_severity_level_code %in% 4:8]
    )
  )

write_csv(ems, "data/clean/ems.csv")
