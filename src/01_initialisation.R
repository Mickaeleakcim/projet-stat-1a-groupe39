library(dplyr)
library(lubridate)
library(stringr)
library(tidyr)

numeros <- loto |>
  tidyr::pivot_longer(
    cols = starts_with("boule_"),
    values_to = "numero"
  ) |>
  group_by(numero) |>
  summarise(
    nombre_sorties = n(),
    derniere_sortie = max(date_de_tirage)
  )

numeros |>
  arrange(derniere_sortie)
