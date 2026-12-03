### 3. Methods

## 3.1 Study design

This project used an ecological, observational analysis to explore the association between smoking prevalence and premature cardiovascular disease (CVD) mortality across geographical areas in England. The analysis examined geographical-level observations across available reporting years rather than individual-level data. It was designed as an exploratory analysis to identify patterns of association, rather than to establish a causal relationship.

## 3.2 Data sources and indicator selection

Data were obtained from the Office for Health Improvement and Disparities (OHID) Fingertips public health profiles using the `fingertipsR` package in R.

Two indicators were selected:

- **Smoking prevalence (Indicator ID: 91183):** regular smoking prevalence among 15-year-olds.

- **Premature CVD mortality (Indicator ID: 93722):** under-75 mortality rate from cardiovascular disease.

Both indicators were retrieved using AreaTypeID 6 to obtain data at the selected geographical level. The available observations were then examined to identify overlapping geographical areas and reporting periods.

The geographical and temporal coverage of the matched dataset varied across reporting years. The observations from 2004 to 2010 represented England as a whole, while subsequent observations included the nine statistical regions of England. This variation in geographical coverage was taken into consideration when interpreting the results, as national-level and regional-level observations represent different geographical units.

## 3.3 Data preparation and cleaning

The raw datasets were imported into R and inspected to assess their structure, reporting periods, geographical coverage, age categories and sex categories.

The age categories differed between the two indicators and were therefore retained as separate variables during data preparation. Smoking prevalence represented regular smoking among 15-year-olds, whereas the CVD indicator measured mortality among people aged under 75. These indicators were not treated as measurements of the same age group. This distinction was considered when interpreting the findings, as the analysis examined an ecological association between two population-level indicators rather than an individual-level relationship.

The datasets were restricted to observations classified as "Persons" and to geographical areas and reporting periods available in both datasets. The relevant variables were selected and renamed to distinguish the smoking and CVD measures.

The smoking dataset contained smoking prevalence values, while the CVD dataset contained premature mortality rates. The age categories were retained separately because the two indicators measure different populations: smoking prevalence among 15-year-olds and CVD mortality among people aged under 75.

Missing values were assessed in the final joined dataset using column-wise missing-value counts. No missing values were identified in the joined dataset, indicating that all 87 matched observations contained complete data for the variables retained in the analysis.

## 3.4 Data integration

The cleaned datasets were combined using an inner join in R. The joining variables were geographical area code (`AreaCode`), reporting period (`Timeperiod`) and sex (`Sex`).

An inner join was selected to ensure that the analysis included only observations for which both smoking prevalence and premature CVD mortality data were available for the same geographical area and reporting period. This approach produced a matched analytical dataset and avoided including unmatched observations from either source. The resulting dataset contained 87 observations.

The final analytical dataset included geographical area, reporting period, sex, the age category associated with each indicator, smoking prevalence and premature CVD mortality.

## 3.5 Statistical analysis and interpretation

Exploratory statistical analysis was conducted to examine the association between smoking prevalence and premature CVD mortality.

Two correlation methods were selected to provide complementary assessments of the relationship.

**Pearson's product-moment correlation** was used to measure the strength and direction of the linear association between the two continuous variables. It was selected to assess whether increases in smoking prevalence were associated with corresponding increases or decreases in CVD mortality.

**Spearman's rank correlation** was also applied to assess the strength and direction of a monotonic association using ranked observations. This method was included because it does not require the relationship to be linear and is less sensitive to extreme values.

Using both methods allowed the consistency of the observed association to be examined from two statistical perspectives.

A two-sided significance level of 0.05 was used. Correlation coefficients and p-values were examined, together with the 95% confidence interval for Pearson's correlation coefficient.

The correlation analyses were exploratory and were not adjusted for potential confounding variables or repeated observations within geographical areas.

The Pearson correlation coefficient indicated a moderate positive linear association between the two variables (r = 0.503, 95% CI: 0.327–0.646, p \< 0.001). Spearman's rank correlation also demonstrated a positive association, although the magnitude was weaker (ρ = 0.328, p = 0.0019).

Together, these findings suggest that geographical observations with higher smoking prevalence tended to have higher premature CVD mortality rates. The positive direction of association was consistent across both statistical methods, although the strength of the observed relationship differed.

These findings should be interpreted cautiously. The analysis is ecological and combines smoking prevalence among 15-year-olds with CVD mortality among people aged under 75. Consequently, it does not establish an individual-level relationship between smoking exposure and CVD mortality. Furthermore, the dataset contains repeated observations from geographical regions across multiple reporting years, alongside earlier England-wide observations. These features may affect the independence and comparability of observations and therefore the interpretation of conventional correlation tests.

Other determinants, including socioeconomic deprivation, healthcare access and lifestyle factors, may also influence CVD mortality and smoking prevalence. As these potential confounders were not adjusted for, the observed association cannot be interpreted as evidence of a causal relationship.

## 3.6 Data visualisation

A scatterplot was created using the `ggplot2` package in R. Smoking prevalence was displayed on the x-axis and premature CVD mortality on the y-axis. Observations were differentiated by geographical area.

A linear regression trend line, together with its confidence ribbon, was added to visualise the overall direction and pattern of the association. The figure was exported as a high-resolution PNG file for inclusion in the project report.

## 3.7 Ethical considerations

The analysis used publicly available, aggregated geographical-level data from OHID Fingertips. No individual-level patient records or personally identifiable information were accessed. The analysis therefore focused on population-level patterns and did not involve direct research participation by individuals.

# 4. Results

## 4.1 Dataset characteristics

Following data retrieval, cleaning and integration, the final analytical dataset contained 87 matched observations. The dataset included 10 geographical area labels, comprising England and nine statistical regions.

The reporting years ranged from 2004 to 2023, covering 15 distinct years. Geographical coverage varied over time, with England-wide observations available from 2004 to 2010 and regional observations represented in subsequent reporting years.

No missing values were identified in the final joined dataset.

## 4.2 Visualisation findings

The scatterplot illustrated an overall positive relationship between smoking prevalence and premature CVD mortality. The fitted linear regression trend line showed an upward direction, indicating that higher smoking prevalence tended to coincide with higher premature CVD mortality across the observations.

The geographical colour coding allowed observations from different areas to be distinguished. However, the plot combined multiple reporting years and geographical levels, and therefore should be interpreted as an exploratory visualisation rather than evidence of a causal relationship.

## 4.3 Sensitivity analysis: regional observations only

A sensitivity analysis was conducted after excluding England-wide observations to examine whether the observed correlations were influenced by differences in geographical coverage.

The regional-only dataset contained 72 observations across nine statistical regions and eight reporting years (2011–2023).

In this analysis, Pearson's correlation coefficient was 0.166 (95% CI: −0.068 to 0.383, p = 0.163), indicating a weak positive linear association that was not statistically significant.

Spearman's rank correlation coefficient was 0.162 (p = 0.173), also indicating a weak positive association that was not statistically significant.

Both coefficients were lower than those obtained from the full dataset. These findings suggest that the strength of the observed association was sensitive to the inclusion of England-wide observations. The results should therefore be interpreted cautiously, particularly given the repeated observations across geographical areas and reporting years.

# 5. Discussion

## 5.1 Principal findings

This project explored whether geographical differences in regular smoking prevalence among 15-year-olds were associated with differences in premature cardiovascular disease (CVD) mortality across England.

The initial analysis of 87 observations identified a moderate positive linear association between smoking prevalence and premature CVD mortality (Pearson's r = 0.503, p \< 0.001). Spearman's rank correlation also demonstrated a positive association (ρ = 0.328, p = 0.0019).

However, the sensitivity analysis excluding England-wide observations produced substantially weaker correlations. Among the 72 regional observations, Pearson's r was 0.166 (p = 0.163), while Spearman's ρ was 0.162 (p = 0.173). Neither regional-only result was statistically significant.

These findings indicate that the association observed in the full dataset was sensitive to geographical composition. The results do not provide sufficient evidence of a clear association between regional adolescent smoking prevalence and premature CVD mortality.

Furthermore, because the indicators represent different age groups and the analysis does not follow individuals over time, the findings cannot establish whether smoking during adolescence contributes to subsequent premature cardiovascular mortality. Longitudinal research incorporating appropriate time lags would be required to investigate this relationship more directly.

Overall, this analysis highlights the importance of geographical comparability, appropriate interpretation of population-level indicators and sensitivity analysis when investigating relationships between public health outcomes.

## 5.2 Strengths and limitations

An important strength of this project was the use of publicly available, routinely collected population health data from OHID Fingertips. The use of standardised indicators provided an opportunity to explore geographical patterns in smoking prevalence and premature CVD mortality across England. The analysis was conducted using R, with a reproducible workflow covering data retrieval, cleaning, integration, statistical analysis and visualisation.

The inclusion of both Pearson's and Spearman's correlation methods provided complementary assessments of the relationship between the indicators. Furthermore, the regional-only sensitivity analysis helped identify how the inclusion of England-wide observations influenced the initial findings.

Several limitations should be considered when interpreting the results.

First, the analysis used an ecological design, meaning that the observations represented geographical populations rather than individuals. Consequently, the findings cannot establish an individual-level relationship between adolescent smoking and subsequent CVD mortality.

Second, the indicators represented different age groups. The smoking indicator measured regular smoking among 15-year-olds, whereas the mortality indicator measured premature CVD deaths among people aged under 75. These measures therefore do not establish whether individuals who smoked during adolescence subsequently experienced cardiovascular mortality.

Third, the analysis combined observations across different reporting years. Cardiovascular disease develops over time, and the analysis did not account for the potential time lag between smoking exposure and subsequent mortality.

Fourth, geographical coverage varied across the dataset. England-wide observations were available for earlier years, whereas regional observations were available for later years. The sensitivity analysis demonstrated that the observed correlation was substantially weaker when England-wide observations were excluded.

Finally, the correlation analyses did not adjust for potential confounding factors, including socioeconomic deprivation, adult smoking prevalence, diet, physical activity and access to healthcare. In addition, repeated observations from the same geographical areas over time may not be statistically independent. Conventional correlation tests do not account for this clustering, which may affect the reliability of their p-values.

These limitations mean that the findings should be interpreted as exploratory evidence of geographical association rather than evidence of a causal relationship.

## 5.3 Public health implications

Despite the limitations of this analysis, adolescent smoking remains an important public health concern because smoking behaviours established early in life may continue into adulthood and contribute to future health risks.

The findings highlight the importance of examining smoking prevalence and cardiovascular outcomes across geographical areas while considering differences in population characteristics, socioeconomic circumstances and healthcare provision.

Public health surveillance should therefore consider both adolescent and adult smoking prevalence when monitoring cardiovascular health inequalities. Prevention strategies targeting smoking initiation among young people, alongside support for smoking cessation among adults, remain important components of cardiovascular disease prevention.

However, this analysis does not establish that regional differences in adolescent smoking prevalence explain differences in premature CVD mortality. Further longitudinal research, incorporating historical smoking exposure and appropriate time intervals, would be needed to investigate this potential relationship more directly.

# 6. Conclusion

This project explored the geographical association between regular smoking prevalence among 15-year-olds and premature cardiovascular disease mortality across England using publicly available OHID Fingertips data.

The initial analysis identified a positive correlation between the two indicators. However, the regional-only sensitivity analysis demonstrated substantially weaker and statistically non-significant associations. This highlighted the importance of geographical comparability when analysing population-level health data.

The findings do not establish a direct relationship between adolescent smoking and subsequent premature cardiovascular mortality. Differences in age groups, reporting periods, geographical coverage and potential confounding factors limit the conclusions that can be drawn.

Nevertheless, the project demonstrates the application of R programming to public health data retrieval, cleaning, integration, statistical analysis and visualisation. It also highlights the importance of critical interpretation, reproducibility and sensitivity analysis when investigating population health patterns.

Future research could use longitudinal data and appropriate time-lagged analyses to investigate whether adolescent smoking prevalence is associated with cardiovascular outcomes later in life.
