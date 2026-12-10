here::i_am("code/make_table_one.R")

AlzheimersData <- read.csv(
  file = here::here("data/AlzheimersDiseaseDataset.csv")
)

AlzheimersRace <- AlzheimersData |>
  dplyr::filter(StratificationCategory2 == "Race/Ethnicity")

library(broom)
library(gtsummary)

table_one <- AlzheimersRace |>
  dplyr::filter(Stratification1 != "Overall") |>
  dplyr::select("Stratification1", "Stratification2") |>
  tbl_summary(by = Stratification2) |>
  modify_spanning_header(c("stat_1", "stat_2", "stat_3", "stat_4", "stat_5") ~ "**Race/Ethnicity**") |>
  add_overall() |>
  add_p()

saveRDS(
  table_one,
  file = here::here("output/table_one.rds")
)