# Arthritis prevalence and associated factors in BRFSS data

**Shelby Mixson · University of Edinburgh · Data Analysis for Epidemiology final project, 2024–25**

This coursework used a teaching extract of the Behavioral Risk Factor Surveillance System (BRFSS) to examine associations between reported arthritis and age group, recorded sex, recent physical activity, and body mass index (BMI). The analytic sample included 359,925 survey records.

## Analysis in R

1. Selected the outcome and four predictors, recoded categorical fields with readable reference groups, and checked the working dataset for missing values.
2. Summarized counts, proportions, and BMI distributions. Created grouped bar charts, a Cleveland dot plot, box plots, histograms, and formatted tables.
3. Used Pearson chi-square tests for categorical comparisons and Welch's t-test for the difference in mean square-root-transformed BMI by arthritis status. Explored distribution shape with Q–Q plots and the BMI–arthritis pattern with an exploratory smooth.
4. Fitted a multivariable logistic regression with all four predictors. Used broom to report adjusted odds ratios and 95% confidence intervals, and gt, gtsummary, and knitr to present the analysis in R Markdown.

## Selected model results

| Comparison | Adjusted odds ratio | 95% confidence interval |
| --- | ---: | ---: |
| Age 65+ vs under 65 | 3.56 | 3.50–3.61 |
| Female vs male, as recorded | 1.54 | 1.52–1.56 |
| Active vs inactive | 0.69 | 0.67–0.70 |
| Square root of BMI, one-unit increase | 1.94 | 1.91–1.97 |

The adjusted model also found higher odds of reported arthritis with higher BMI. The BMI coefficient applies to a one-unit change on the square-root BMI scale, not a one-point increase in raw BMI.

## Code example

[analysis-example.R](analysis-example.R) is a cleaned, dependency-free excerpt adapted from the coursework. It takes a local, authorized teaching extract with columns `arthritis`, `female`, `age65plus`, `active` (all coded 0 or 1), and `bmi` (positive numeric). Run `Rscript analysis-example.R /path/to/extract.csv`. It checks input fields, creates labeled factors, reports contingency tables and within-group proportions, runs Pearson and Welch comparisons, and fits the adjusted model. The example uses Wald confidence intervals, which can differ slightly from the original report.

The estimates above are from the original coursework output table. The portfolio script has not been rerun against the course extract, which is not included.

## Interpretation and next steps

These are adjusted associations in a cross-sectional teaching extract, not causal effects, estimates of incident risk, or a validated prediction model. Reported arthritis may affect activity rather than the other way around, and other factors may confound the associations. The analysis did not incorporate BRFSS survey weights or its complex design, so estimates and intervals should not be presented as nationally representative. A follow-up would use the appropriate survey-design variables, check the functional form of BMI on the logit scale, and verify reference groups and denominators before reporting crude prevalence ratios.

This is a portfolio summary of the original assignment. The course-supplied data, assignment files, and student identifier are not included.