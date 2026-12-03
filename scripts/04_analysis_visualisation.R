
# ============================================================
# PROJECT: Smoking Prevalence and Premature CVD Mortality
# SCRIPT: 04_analysis_visualisation.R
# PURPOSE: Correlation analysis and data visualisation
# ============================================================

# 0. Load required packages ----------------------------------

library(ggplot2)
library(dplyr)


# 1. Load joined dataset -------------------------------------

joined_df <- read.csv(
  "data/processed/joined_cvd_smoking.csv"
)


# 1. Calculate Spearman correlation -------------------------

cor_spearman <- cor.test(
  joined_df$Value_smk,
  joined_df$Value_cvd,
  method = "spearman",
  use = "complete.obs",
  exact = FALSE
)

print(cor_spearman)


# 2. Calculate Pearson correlation --------------------------

cor_pearson <- cor.test(
  joined_df$Value_smk,
  joined_df$Value_cvd,
  method = "pearson",
  use = "complete.obs"
)

print(cor_pearson)


# 3. Create scatter plot -------------------------------------

p <- ggplot(
  joined_df,
  aes(x = Value_smk, y = Value_cvd)
) +
  
  geom_point(
    aes(colour = AreaName),
    size = 2.5,
    alpha = 0.75
  ) +
  
  geom_smooth(
    method = "lm",
    se = TRUE,
    colour = "black",
    linetype = "dashed"
  ) +
  
  labs(
    title = "Regional Smoking Prevalence vs. Premature CVD Mortality",
    subtitle = "Government Office Regions, overlapping time periods",
    x = "Smoking prevalence (%)",
    y = "Premature CVD mortality rate",
    colour = "Region"
  ) +
  
  theme_minimal()


# 4. Display plot --------------------------------------------

print(p)


# 5. Save plot as PNG ----------------------------------------

ggsave(
  filename = "outputs/figures/smoking_vs_cvd_mortality_scatter.png",
  plot = p,
  width = 9,
  height = 6,
  units = "in",
  dpi = 300
)

# ============================================================
# SENSITIVITY ANALYSIS: REGIONAL OBSERVATIONS ONLY
# ============================================================

# Exclude England-wide observations
regional_df <- joined_df %>%
  filter(AreaName != "England")

# Check number of regional observations
nrow(regional_df)

# Pearson correlation
cor_pearson_regional <- cor.test(
  regional_df$Value_smk,
  regional_df$Value_cvd,
  method = "pearson"
)

# Spearman correlation
cor_spearman_regional <- cor.test(
  regional_df$Value_smk,
  regional_df$Value_cvd,
  method = "spearman",
  exact = FALSE
)

# Display results
print(cor_pearson_regional)
print(cor_spearman_regional)