library(tidyverse)

if (!file.exists("data/raw/primary.csv")) {
  download.file(
    "https://data.cms.gov/provider-data/sites/default/files/dataset-archives/theme/doctors-clinicians/doctors-clinicians_2024-12-12.zip",
    "data/raw/primary.zip",
    mode = "wb"
  )
  
  unzip(
    "data/raw/primary.zip",
    files = "DAC_NationalDownloadableFile.csv",
    exdir = "data/raw"
  )
  
  file.rename(
    "data/raw/DAC_NationalDownloadableFile.csv",
    "data/raw/primary.csv"
  )
  
  file.remove("data/raw/primary.zip")
}
 
primary_care <- read_csv("data/raw/primary.csv") |>
  filter(
    State == "NY",
    pri_spec %in% c(
      "FAMILY PRACTICE",
      "INTERNAL MEDICINE",
      "GENERAL PRACTICE",
      "GERIATRIC MEDICINE",
      "PEDIATRIC MEDICINE"
    )
  ) |>
  mutate(`ZIP Code` = substr(`ZIP Code`, 1, 5)) |>
  group_by(`ZIP Code`) |>
  summarise(physician_count = n_distinct(NPI, na.rm = TRUE))

write_csv(primary_care, "data/clean/primary_care.csv")
