# Portfolio excerpt adapted from Edinburgh epidemiology coursework.
# Usage: Rscript analysis-example.R <authorized-teaching-extract.csv>
# Required columns: arthritis, female, age65plus, active (0/1), bmi (positive).
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) {
  stop("Usage: Rscript analysis-example.R <authorized-teaching-extract.csv>")
}
fields <- c("arthritis", "female", "age65plus", "active", "bmi")
raw <- read.csv(args[[1L]])
if (!all(fields %in% names(raw))) stop("Missing expected input columns.")
dat <- raw[fields]
if (anyNA(dat)) stop("Check and resolve missing values before analysis.")
for (name in fields[1:4]) {
  if (!all(dat[[name]] %in% c(0, 1))) stop(paste("Expected 0/1 in", name))
}
if (!is.numeric(dat$bmi) || any(!is.finite(dat$bmi) | dat$bmi <= 0)) {
  stop("Expected finite, positive BMI values.")
}
dat$arthritis <- factor(dat$arthritis, levels = c(0, 1), labels = c("No", "Yes"))
dat$sex <- factor(dat$female, levels = c(0, 1), labels = c("Male", "Female"))
dat$age_group <- factor(dat$age65plus, levels = c(0, 1), labels = c("Under 65", "65+"))
dat$activity <- factor(dat$active, levels = c(0, 1), labels = c("Inactive", "Active"))
dat$sqrt_bmi <- sqrt(dat$bmi)

for (name in c("sex", "age_group", "activity")) {
  tab <- table(dat[[name]], dat$arthritis)
  cat("\n", name, "\n", sep = "")
  print(tab)
  print(prop.table(tab, margin = 1))
  print(chisq.test(tab))
}
print(t.test(sqrt_bmi ~ arthritis, data = dat, var.equal = FALSE))

# Unweighted model for associations, not nationally representative estimates.
fit <- glm(arthritis ~ sex + age_group + activity + sqrt_bmi,
           data = dat, family = binomial())
co <- summary(fit)$coefficients[-1, , drop = FALSE]
est <- co[, "Estimate"]
se <- co[, "Std. Error"]
z <- qnorm(0.975)
print(data.frame(
  term = rownames(co),
  adjusted_odds_ratio = exp(est),
  wald_ci_low = exp(est - z * se),
  wald_ci_high = exp(est + z * se),
  row.names = NULL
), row.names = FALSE)
