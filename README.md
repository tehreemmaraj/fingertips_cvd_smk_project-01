# Smoking Prevalence and Premature Cardiovascular Mortality in England

## Project overview

This project explores the association between regular smoking prevalence among 15-year-olds and premature cardiovascular disease (CVD) mortality across geographical areas in England.

Using publicly available data from the Office for Health Improvement and Disparities (OHID) Fingertips platform, the project demonstrates a reproducible public health data analysis workflow using R.

The workflow includes data retrieval, cleaning, integration, statistical analysis, sensitivity analysis and visualisation.

## Research question

Is geographical variation in regular smoking prevalence among 15-year-olds associated with variation in premature cardiovascular disease mortality across England?

## Data sources

Data were obtained from:

- **Organisation:** Office for Health Improvement and Disparities (OHID)

- **Platform:** Fingertips Public Health Profiles

- **R package:** `fingertipsR`

### Indicators

| Indicator                  | Indicator ID | Population     |
|----------------------------|--------------|----------------|
| Regular smoking prevalence | 91183        | 15-year-olds   |
| Premature CVD mortality    | 93722        | Under 75 years |

**Geographical level:** AreaTypeID 6.

The analysis used overlapping geographical areas, reporting periods and the Persons category from both datasets. The two indicators represent different age groups.

## Methods and analytical workflow

The project was developed in R and organised into four main analytical scripts.

1.  **Data retrieval:** Downloading OHID indicators using `fingertipsR`.

2.  **Data cleaning:** Inspecting variables and selecting overlapping geographical areas, reporting periods and sex categories.

3.  **Data integration:** Combining datasets using an inner join based on geographical area, reporting period and sex.

4.  **Statistical analysis:** Applying Pearson's product-moment correlation and Spearman's rank correlation.

5.  **Sensitivity analysis:** Repeating correlation analyses after excluding England-wide observations.

6.  **Data visualisation:** Creating a scatterplot using `ggplot2`.

## Results

### Initial analysis: full dataset

The full joined dataset contained 87 observations, including England-wide and regional observations.

| Statistical measure             | Result      |
|---------------------------------|-------------|
| Pearson correlation (r)         | 0.503       |
| Pearson p-value                 | 6.70 × 10⁻⁷ |
| Pearson 95% confidence interval | 0.327–0.646 |
| Spearman correlation (ρ)        | 0.328       |
| Spearman p-value                | 0.00194     |

Both correlation methods indicated a positive association in the full dataset.

### Sensitivity analysis: regional observations only

England-wide observations were excluded to examine whether the initial findings were influenced by geographical composition.

The resulting dataset contained 72 observations across nine statistical regions and eight reporting years.

| Statistical measure             | Result       |
|---------------------------------|--------------|
| Pearson correlation (r)         | 0.166        |
| Pearson p-value                 | 0.1627       |
| Pearson 95% confidence interval | −0.068–0.383 |
| Spearman correlation (ρ)        | 0.162        |
| Spearman p-value                | 0.1733       |

Both regional-only correlations were weaker and were not statistically significant at the 0.05 level.

### Interpretation

The initial positive association was substantially weaker when England-wide observations were excluded. This indicates that the findings were sensitive to geographical composition.

The analysis does not establish a clear regional association between adolescent smoking prevalence and premature CVD mortality, nor does it demonstrate a causal or individual-level relationship.

## Visualisation

The project includes a scatterplot illustrating smoking prevalence against premature CVD mortality, with observations distinguished by geographical area and a fitted linear trend line.

## Limitations

- The ecological design does not allow conclusions about individual-level relationships or causality.

- The smoking indicator measures regular smoking among 15-year-olds, whereas the CVD indicator measures mortality among people aged under 75.

- The analysis combines observations from different reporting years and does not account for the potential time lag between smoking exposure and cardiovascular outcomes.

- Geographical coverage varies across reporting years, with England-wide observations in earlier years and regional observations in later years.

- Repeated observations from the same geographical areas may not be statistically independent.

- Potential confounding factors, including socioeconomic deprivation, adult smoking prevalence, diet, physical activity and healthcare access, were not adjusted for.

- Conventional correlation tests do not account for repeated observations within geographical areas, so their p-values should be interpreted cautiously.

## Repository structure

fingertips-cvd-project/ │ ├── data/ │ ├── raw/ │ └── processed/ │ ├── outputs/ │ └── figures/ │ └── smoking_vs_cvd_mortality_scatter.png │ ├── scripts/ │ ├── 01_data_retrieval.R │ ├── 02_data_cleaning.R │ ├── 03_data_joining.R │ └── 04_analysis_visualisation.R │ ├── run_project.R ├── analysis_report.md ├── README.md └── fingertips-cvd-project.Rproj

```         
```

## Tools and technologies

- R

- RStudio

- `fingertipsR`

- `tidyverse`

- `dplyr`

- `ggplot2`

## Reproducibility

The master script `run_project.R` executes the project workflow sequentially:

1.  Data retrieval

2.  Data cleaning

3.  Data joining

4.  Statistical analysis and visualisation, including sensitivity analysis

The project uses publicly available OHID Fingertips data. Data-source attribution and applicable reuse conditions should be retained when redistributing project materials.

## Author

**Dr Tehreem Maraj**

MBBS \| Candidate MPH \| R Programming \| Health Data Analysis

Public health data analysis portfolio project.
