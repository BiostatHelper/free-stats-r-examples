# Free example 3: Pearson (or Spearman) correlation + APA results sentence
# Works with base R only. No packages needed.
# Example data: R's built-in cars data (car speed and stopping distance).
# To use your own data, change the lines under "YOUR SETTINGS".

# ---- YOUR SETTINGS ----------------------------------------------------------
dat    <- cars         # your data, e.g. dat <- read.csv("mydata.csv")
x      <- "speed"      # first numeric column
y      <- "dist"       # second numeric column
method <- "pearson"    # "pearson", or "spearman" if data are not normal / ordinal

# ---- ANALYSIS (no need to edit) ---------------------------------------------
nolz  <- function(x) sub("^(-?)0", "\\1", sprintf("%.2f", x))   # APA: no leading zero
apa_p <- function(p) if (p < .001) "p < .001" else paste0("p = ", sub("^0", "", sprintf("%.3f", p)))

ok <- complete.cases(dat[, c(x, y)])
a  <- dat[[x]][ok]
b  <- dat[[y]][ok]
n  <- length(a)

ct <- suppressWarnings(cor.test(a, b, method = method))
r  <- unname(ct$estimate)
size <- if (abs(r) < .10) "a very weak" else if (abs(r) < .30) "a weak" else if (abs(r) < .50) "a moderate" else "a strong"
sign <- if (r >= 0) "positive" else "negative"
sig  <- if (ct$p.value < .05) "significant" else "non-significant"

cat("\nAPA results sentence:\n\n")
if (method == "pearson") {
  cat(sprintf("There was %s, %s, %s correlation between %s and %s, r(%d) = %s, 95%% CI [%s, %s], %s.\n\n",
              size, sign, sig, x, y, n - 2, nolz(r),
              nolz(ct$conf.int[1]), nolz(ct$conf.int[2]), apa_p(ct$p.value)))
} else {
  cat(sprintf("There was %s, %s, %s correlation between %s and %s, rs(%d) = %s, %s.\n\n",
              size, sign, sig, x, y, n - 2, nolz(r), apa_p(ct$p.value)))
}

# Tip: always look at the scatter plot too.
plot(a, b, xlab = x, ylab = y)

# Need all 12 common tests (ANOVA, Mann-Whitney, regression ...) in R and SPSS? Free:
# https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github
