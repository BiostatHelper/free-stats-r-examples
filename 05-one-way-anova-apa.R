# Free example 5: One-way ANOVA + Tukey post hoc + APA results sentence
# Works with base R only. No packages needed.
# Use it to compare 3 or more independent groups on a numeric outcome.
# Example data: R's built-in PlantGrowth (plant weight in a control group and 2 treatment groups).

# ---- YOUR SETTINGS ----------------------------------------------------------
dat     <- PlantGrowth   # your data, e.g. dat <- read.csv("mydata.csv")
outcome <- "weight"      # column with the numeric outcome
group   <- "group"       # column with the groups (3 or more)

# ---- ANALYSIS (no need to edit) ---------------------------------------------
f2    <- function(x) sprintf("%.2f", x)
nolz  <- function(x) sub("^(-?)0", "\\1", sprintf("%.2f", x))   # APA: no leading zero
apa_p <- function(p) if (p < .001) "p < .001" else paste0("p = ", sub("^0", "", sprintf("%.3f", p)))

ok <- !is.na(dat[[outcome]]) & !is.na(dat[[group]])
y  <- dat[[outcome]][ok]
g  <- factor(dat[[group]][ok])

cat("\nDescriptive statistics:\n")
for (lv in levels(g)) cat(sprintf("  %-12s n = %d, M = %s, SD = %s\n", lv, sum(g == lv), f2(mean(y[g == lv])), f2(sd(y[g == lv]))))

fit <- aov(y ~ g)
tab <- summary(fit)[[1]]
Fv  <- tab[1, "F value"]; p <- tab[1, "Pr(>F)"]
df1 <- tab[1, "Df"];      df2 <- tab[2, "Df"]
eta2 <- tab[1, "Sum Sq"] / sum(tab[, "Sum Sq"])   # eta squared

welch <- oneway.test(y ~ g)   # Welch's ANOVA: use this if group SDs are very different
cat(sprintf("\nCheck: Bartlett's test of equal variances %s; Welch's ANOVA F(%s, %s) = %s, %s\n",
            apa_p(bartlett.test(y ~ g)$p.value), welch$parameter[1], f2(welch$parameter[2]),
            f2(welch$statistic), apa_p(welch$p.value)))

cat("\nAPA results sentence:\n\n")
if (p < .05) {
  tk <- TukeyHSD(fit)[[1]]
  sig <- tk[tk[, "p adj"] < .05, , drop = FALSE]
  pairs <- if (nrow(sig) == 0) "none of the pairwise differences was significant" else
    paste(sprintf("%s differed from %s (mean difference = %s, %s)",
                  sub("-.*", "", rownames(sig)), sub(".*-", "", rownames(sig)),
                  f2(sig[, "diff"]), sapply(sig[, "p adj"], apa_p)), collapse = "; ")
  cat(sprintf("A one-way ANOVA showed a significant effect of %s on %s, F(%d, %d) = %s, %s, \u03b7\u00b2 = %s. Tukey post hoc tests showed that %s.\n\n",
              group, outcome, df1, df2, f2(Fv), apa_p(p), nolz(eta2), pairs))
} else {
  cat(sprintf("A one-way ANOVA showed no significant effect of %s on %s, F(%d, %d) = %s, %s, \u03b7\u00b2 = %s.\n\n",
              group, outcome, df1, df2, f2(Fv), apa_p(p), nolz(eta2)))
}

boxplot(y ~ g, xlab = group, ylab = outcome)

# More tests (12 in total, R + SPSS), free:
# https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github
