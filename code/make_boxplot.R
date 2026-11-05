here::i_am("code/make_boxplot.R")

AlzheimersData <- read.csv(
  file = here::here("data/AlzheimersDiseaseDataset.csv")
)

AlzheimersRace <- AlzheimersData |>
  dplyr::filter(StratificationCategory2 == "Race/Ethnicity")

library(ggplot2)

boxplot <- ggplot(AlzheimersRace, aes(Stratification2, Data_Value)) + 
  geom_boxplot() + 
  theme_bw() + 
  labs(title = "Percentage Estimates within Race/Ethnicity",
       x = "Race/Ethnicity", y = "Percentage")

ggsave(
  here::here("output/boxplot.png"),
  plot = boxplot,
  device = "png"
)