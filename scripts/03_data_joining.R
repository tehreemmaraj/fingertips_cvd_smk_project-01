
# ============================================================
# PROJECT: Smoking Prevalence and Premature CVD Mortality
# SCRIPT: 03_data_joining.R
# PURPOSE: Combine smoking and CVD datasets
# ============================================================

# 0. Load required packages ----------------------------------

library(dplyr)


# 1. Load cleaned datasets -----------------------------------

smk_clean <- read.csv(
  "data/processed/smoking_prevalence_clean.csv"
)

cvd_clean <- read.csv(
  "data/processed/cvd_mortality_clean.csv"
)


# 1. Join the cleaned datasets -------------------------------

joined_df <- smk_clean %>%
  select(-AreaName) %>%
  inner_join(
    cvd_clean,
    by = c("AreaCode", "Timeperiod", "Sex"),
    relationship = "one-to-one"
  ) %>%
  select(
    AreaCode,
    AreaName,
    Timeperiod,
    Sex,
    Age_cvd,
    Age_smk,
    Value_smk,
    Value_cvd
  )


# 2. Inspect the joined dataset ------------------------------

glimpse(joined_df)


# 3. Check number of observations ---------------------------

nrow(joined_df)


# 4. Check for missing values --------------------------------

colSums(is.na(joined_df))

# 5. Save joined dataset -------------------------------------

write.csv(
  joined_df,
  "data/processed/joined_cvd_smoking.csv",
  row.names = FALSE
)
