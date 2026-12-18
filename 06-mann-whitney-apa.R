# Free example 6: Mann-Whitney U test + effect size r + APA results sentence
# Works with base R only. No packages needed.
# Use it instead of the independent t-test when the outcome is ordinal, very skewed or has outliers.
# Example data: R's built-in InsectSprays (insect counts after spray A and spray C).

# ---- YOUR SETTINGS ----------------------------------------------------------
dat     <- subset(InsectSprays, spray %in% c("A", "C"))   # your data, e.g. read.csv("mydata.csv")
outcome <- "count"   # column with the outcome
group   <- "spray"   # column with the 2 groups

# ---- ANALYSIS (no need to edit) ---------------------------------------------
f2    <- function(x) sprintf("%.2f", x)
nolz  <- function(x) sub("^(-?)0", "\\1", sprintf("%.2f", x))   # APA: no leading zero
apa_p <- function(p) if (p < .001) "p < .001" else paste0("p = ", sub("^0", "", sprintf("%.3f", p)))
mdn_iqr <- function(v) sprintf("Mdn = %s, IQR = %s", f2(median(v)), f2(IQR(v)))

ok <- !is.na(dat[[outcome]]) & !is.na(dat[[group]])
y  <- dat[[outcome]][ok]
g  <- factor(dat[[group]][ok])   # unused groups are dropped
if (nlevels(g) != 2) stop("The group column must have exactly 2 groups.")
lv <- levels(g)
y1 <- y[g == lv[1]]
y2 <- y[g == lv[2]]

wt <- wilcox.test(y1, y2, exact = FALSE, correct = FALSE)   # normal approximation, corrected for ties
U  <- unname(wt$statistic)              # R's W is the Mann-Whitney U of group 1
z  <- qnorm(wt$p.value / 2)             # z from the two-sided p value
r  <- abs(z) / sqrt(length(y1) + length(y2))

direction <- if (median(y1) > median(y2)) "higher" else "lower"
cat("\nAPA results sentence:\n\n")
if (wt$p.value < .05) {
  cat(sprintf("A Mann-Whitney U test showed that %s was significantly %s in group %s (%s, n = %d) than in group %s (%s, n = %d), U = %s, z = %s, %s, r = %s.\n\n",
              outcome, direction, lv[1], mdn_iqr(y1), length(y1), lv[2], mdn_iqr(y2), length(y2),
              format(U), f2(-abs(z)), apa_p(wt$p.value), nolz(r)))
} else {
  cat(sprintf("A Mann-Whitney U test showed no significant difference in %s between group %s (%s, n = %d) and group %s (%s, n = %d), U = %s, z = %s, %s, r = %s.\n\n",
              outcome, lv[1], mdn_iqr(y1), length(y1), lv[2], mdn_iqr(y2), length(y2),
              format(U), f2(-abs(z)), apa_p(wt$p.value), nolz(r)))
}

boxplot(y ~ g, xlab = group, ylab = outcome)

# More tests (12 in total, R + SPSS), free:
# https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github
