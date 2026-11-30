library(tidyverse)
library(janitor)

data(heart, package="asbio")


HeartRate = heart |>  
    clean_names(case = "upper_camel") |>
    mutate(TimeF=Time, Time=as.numeric(TimeF)) |>
    mutate(Group = as.numeric(Drug), SubjectID = as.factor(paste0("G", Group, "S", Subject))) |>
    select(-Group, -Subject)

usethis::use_data(HeartRate, overwrite = TRUE)
