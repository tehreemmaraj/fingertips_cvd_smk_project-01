
# ============================================================
# PROJECT: Smoking Prevalence and Premature CVD Mortality
# SCRIPT: 02_data_cleaning.R
# PURPOSE: Inspect, compare and prepare the two datasets
# ============================================================

# 0. Load required packages ----------------------------------

library(dplyr)

# 1. Load raw datasets ---------------------------------------

df_smk_prv <- read.csv("data/raw/smoking_prevalence_raw.csv")

df_cvd <- read.csv("data/raw/cvd_mortality_raw.csv")

# 1. Inspect original smoking prevalence dataset -------------

glimpse(df_smk_prv)

unique(df_smk_prv$Timeperiod)
unique(df_smk_prv$Age)
unique(df_smk_prv$Sex)


# 2. Inspect original CVD mortality dataset ------------------

glimpse(df_cvd)

unique(df_cvd$Timeperiod)
unique(df_cvd$Age)
unique(df_cvd$Sex)


# 3. Identify overlapping time periods ----------------------

overlapping_periods <- intersect(
  unique(df_smk_prv$Timeperiod),
  unique(df_cvd$Timeperiod)
)

print(overlapping_periods)


# 4. Identify overlapping geographical areas ----------------

overlapping_areas <- intersect(
  unique(df_smk_prv$AreaCode),
  unique(df_cvd$AreaCode)
)

print(overlapping_areas)


# 5. Identify overlapping demographic categories ------------

# Sex
overlapping_sex <- intersect(
  unique(df_smk_prv$Sex),
  unique(df_cvd$Sex)
)

print(overlapping_sex)


# Age
overlapping_age <- intersect(
  unique(df_smk_prv$Age),
  unique(df_cvd$Age)
)

print(overlapping_age)


# 6. Prepare smoking prevalence dataset ---------------------

smk_clean <- df_smk_prv %>%
  filter(
    AreaCode %in% overlapping_areas,
    Timeperiod %in% overlapping_periods,
    Sex == "Persons"
  ) %>%
  select(
    AreaCode,
    AreaName,
    Timeperiod,
    Sex,
    Age_smk = Age,
    Value_smk = Value
  )


# 7. Prepare CVD mortality dataset ---------------------------

cvd_clean <- df_cvd %>%
  filter(
    AreaCode %in% overlapping_areas,
    Timeperiod %in% overlapping_periods,
    Sex == "Persons"
  ) %>%
  select(
    AreaCode,
    Timeperiod,
    AreaName,
    Sex,
    Age_cvd = Age,
    Value_cvd = Value
  )


# 8. Check for duplicate area-period combinations ------------

# Smoking dataset
nrow(smk_clean)

n_distinct(
  smk_clean$AreaCode,
  smk_clean$Timeperiod
)


# CVD dataset
nrow(cvd_clean)

n_distinct(
  cvd_clean$AreaCode,
  cvd_clean$Timeperiod
)

# 9. Save cleaned datasets -----------------------------------

write.csv(
  smk_clean,
  "data/processed/smoking_prevalence_clean.csv",
  row.names = FALSE
)

write.csv(
  cvd_clean,
  "data/processed/cvd_mortality_clean.csv",
  row.names = FALSE
)
