library(aws.s3)

bucket_name <- "mickaeleakcim"
file_path <- "s3://mickaeleakcim/Diffusion/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

# Export df communes
aws.s3::s3write_using(
  loto2,
  FUN = readr::write_csv,
  object = "s3://mickaeleakcim/Diffusion/loto.csv",
  bucket = "mickaeleakcim",
  opts = list("region" = "")
)
