# Physical Activity, BMI, and Age at Death in Care Homes

**University of Edinburgh coursework · R · 2024**

This project used a teaching dataset with 341 observations across two care homes. It asked whether recorded activity differed across the homes, and how activity related to BMI and age at death.

## Analysis

- Recoded and ordered categorical variables, filtered to complete records for selected comparisons, and summarized participant characteristics by site using means, standard deviations, medians, and IQRs.
- Used Pearson’s chi-square test to compare activity categories across homes, and Welch’s two-sample t-test to compare mean percentage of time in moderate activity.
- Used the Kruskal–Wallis rank-sum test to compare age at death across four activity categories. This omnibus test does not identify which groups differ.
- Used Pearson correlations with 95% confidence intervals and simple linear regression to examine associations. Visualized distributions and group comparisons with faceted histograms, density overlays, box plots, and scatterplots with fitted lines. Built formatted tables with gtsummary and gt.

## Reading the results

The site comparisons did not find evidence of a difference in activity categories or in mean time spent in moderate activity. Age at death differed across activity groups in the omnibus rank test, but moderate-activity time alone had little linear association with age at death (r ≈ 0.05; 95% CI −0.06 to 0.15). BMI and moderate-activity time were inversely associated (r ≈ −0.56; 95% CI −0.63 to −0.48).

The reported regression modeled **percentage of time in moderate activity as the outcome** and BMI as the predictor. The fitted slope was approximately −3.06 percentage points of moderate-activity time per one-unit higher BMI (95% CI −3.55 to −2.57); it does not support reading the coefficient in reverse. These are unadjusted associations in the teaching sample. The analysis does not establish an activity intervention effect or estimate survival time.

The original course submission and teaching dataset are not included.
