# Free example 4: Paired-samples t-test + APA results sentence
# Works with base R only. No packages needed.
# Use it when the SAME people are measured twice (before/after, left/right ...).
# Example data: R's built-in sleep data (extra sleep of 10 patients with drug 1 and drug 2).
# Your data should have one row per person and one column for each measurement.

# ---- YOUR SETTINGS ----------------------------------------------------------
dat <- data.frame(drug1 = sleep$extra[sleep$group == 1],
                  drug2 = sleep$extra[sleep$group == 2])   # your data, e.g. read.csv("mydata.csv")
time1   <- "drug1"          # column with the first measurement
time2   <- "drug2"          # column with the second measurement
outcome <- "extra sleep (hours)"   # how the outcome reads in the sentence

# ---- ANALYSIS (no need to edit) ---------------------------------------------
f2    <- function(x) sprintf("%.2f", x)
apa_p <- function(p) if (p < .001) "p < .001" else paste0("p = ", sub("^0", "", sprintf("%.3f", p)))

ok <- complete.cases(dat[, c(time1, time2)])
a  <- dat[[time1]][ok]
b  <- dat[[time2]][ok]
dif <- b - a

tt <- t.test(b, a, paired = TRUE)
dz <- mean(dif) / sd(dif)   # Cohen's d_z for paired data

cat("\nCheck: Shapiro-Wilk test of the differences:", apa_p(shapiro.test(dif)$p.value),
    "\n(If p < .05 and the sample is small, think about the Wilcoxon signed-rank test.)\n")

change <- if (mean(dif) > 0) "increased" else "decreased"
cat("\nAPA results sentence:\n\n")
if (tt$p.value < .05) {
  cat(sprintf("A paired-samples t-test showed that %s %s significantly from %s (M = %s, SD = %s) to %s (M = %s, SD = %s), t(%d) = %s, %s, mean difference = %s, 95%% CI [%s, %s], Cohen's d_z = %s.\n\n",
              outcome, change, time1, f2(mean(a)), f2(sd(a)), time2, f2(mean(b)), f2(sd(b)),
              as.integer(tt$parameter), f2(tt$statistic), apa_p(tt$p.value),
              f2(mean(dif)), f2(tt$conf.int[1]), f2(tt$conf.int[2]), f2(dz)))
} else {
  cat(sprintf("A paired-samples t-test showed no significant change in %s between %s (M = %s, SD = %s) and %s (M = %s, SD = %s), t(%d) = %s, %s, mean difference = %s, 95%% CI [%s, %s], Cohen's d_z = %s.\n\n",
              outcome, time1, f2(mean(a)), f2(sd(a)), time2, f2(mean(b)), f2(sd(b)),
              as.integer(tt$parameter), f2(tt$statistic), apa_p(tt$p.value),
              f2(mean(dif)), f2(tt$conf.int[1]), f2(tt$conf.int[2]), f2(dz)))
}

# More tests (12 in total, R + SPSS), free:
# https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github
