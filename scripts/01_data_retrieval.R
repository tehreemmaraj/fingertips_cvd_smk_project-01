
# ============================================================
# PROJECT: Smoking Prevalence and Premature CVD Mortality
# DATA SOURCE: OHID Fingertips
# RETRIEVAL PACKAGE: fingertipsR
# PURPOSE: Retrieve and select relevant public health indicators
# ============================================================


# 1. Load required packages ----------------------------------

library(fingertipsR)
library(dplyr)
library(stringr)


# 2. Retrieve Fingertips indicator catalogue -----------------

all_indicators <- indicators_unique()


# 3. Identify premature cardiovascular mortality indicator ---

cvd_indicators <- all_indicators %>%
  filter(
    str_detect(IndicatorName, regex("cardiovascular", ignore_case = TRUE)) &
      str_detect(IndicatorName, regex("under 75|mortality", ignore_case = TRUE))
  )


# 4. Identify smoking prevalence indicator -------------------

smk_indicators <- all_indicators %>%
  filter(
    str_detect(IndicatorName, regex("smoking prevalence", ignore_case = TRUE))
  )


# 5. Check geographical levels --------------------------------

indicator_areatypes(IndicatorID = 91183)
indicator_areatypes(IndicatorID = 93722)

area_types()


# 6. Select common geographical level ------------------------

shared_area_type <- 6


# 7. Retrieve cardiovascular mortality data ------------------

df_cvd <- fingertips_data(
  IndicatorID = 93722,
  AreaTypeID = shared_area_type
)


# 8. Retrieve smoking prevalence data -------------------------

df_smk_prv <- fingertips_data(
  IndicatorID = 91183,
  AreaTypeID = shared_area_type
)


# 9. Save original retrieved datasets ------------------------

write.csv(
  df_cvd,
  "data/raw/cvd_mortality_raw.csv",
  row.names = FALSE
)

write.csv(
  df_smk_prv,
  "data/raw/smoking_prevalence_raw.csv",
  row.names = FALSE
)
