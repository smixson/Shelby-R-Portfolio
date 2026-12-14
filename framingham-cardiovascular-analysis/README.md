# Framingham cardiovascular health analysis in R

**Shelby Mixson · University of Edinburgh coursework · Data Analysis with R (PUHR11103)**

I used an observational Framingham teaching dataset to examine how smoking, age, and blood pressure relate to cardiovascular health. The dataset used in the assignment contained 4,434 records and 15 variables. This portfolio page summarizes my own analysis; it does not redistribute the dataset or the course submission.

## Questions

- How did the recorded proportion of coronary heart disease (CHD) vary by smoking status and age group?
- How did systolic blood pressure and the recorded prevalence of hypertension differ between people classified as current smokers and non-smokers?
- When I looked at women and men separately, how did the distributions and results differ for age, smoking, hypertension, BMI, systolic blood pressure, and total cholesterol?

## What I did

1. Imported and inspected the CSV in R. Checked data types, recoded categorical variables with readable labels, grouped ages, and documented the use of complete cases for comparisons.
2. Used contingency tables, descriptive summaries, box plots, histograms, and grouped bar charts to inspect distributions, outliers, and sample sizes.
3. Used chi-square tests for associations between categorical variables, Welch two-sample t-tests for differences in means, and unadjusted ratios of proportions with confidence intervals for selected two-by-two comparisons.
4. Presented results in R Markdown using tidyverse, ggplot2, gtsummary, and epitools. Repeated selected comparisons by sex and documented where the patterns differed.

## What the results can support

These were exploratory, unadjusted comparisons in an observational dataset. Group differences can reflect confounding, including differences in age, medication use, or the composition of the comparison groups. Complete-case filtering can also change who is represented in each comparison. For the hypertension analysis, the ratio describes recorded prevalence, not the risk of developing hypertension. Different subgroup p-values do not by themselves demonstrate an interaction, and running multiple comparisons increases the chance of a false positive.

For a follow-up, I would predefine the primary comparison, check denominators and exposure reference groups directly from the data, and fit an adjusted model before drawing stronger conclusions. The original assignment did not fit or validate a prediction model.

## Data and reproducibility

The course-supplied CSV is not included, so this page is not a runnable reproduction. The methods above can be adapted to a public or synthetic dataset whose terms permit redistribution.
