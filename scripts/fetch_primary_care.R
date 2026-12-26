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