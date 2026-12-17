# Free example 2: Chi-square test of independence + APA results sentence
# Works with base R only. No packages needed.
# Example data: a small 2 x 2 table typed in below (100 patients).
# To use your own raw data instead, use:  tab <- table(dat$group, dat$outcome)

# ---- YOUR SETTINGS ----------------------------------------------------------
tab <- matrix(c(30, 20,
                15, 35),
              nrow = 2, byrow = TRUE,
              dimnames = list(Group   = c("Intervention", "Control"),
                              Outcome = c("Improved", "Not improved")))
var1 <- "group"     # how the row variable reads in the sentence
var2 <- "outcome"   # how the column variable reads in the sentence

# ---- ANALYSIS (no need to edit) ---------------------------------------------
f2    <- function(x) sprintf("%.2f", x)
nolz  <- function(x) sub("^(-?)0", "\\1", sprintf("%.2f", x))   # APA: no leading zero
apa_p <- function(p) if (p < .001) "p < .001" else paste0("p = ", sub("^0", "", sprintf("%.3f", p)))

cat("\nCounts:\n");                    print(tab)
cat("\nRow percentages:\n");           print(round(prop.table(tab, 1) * 100, 1))

ct <- suppressWarnings(chisq.test(tab, correct = FALSE))   # Pearson chi-square
n  <- sum(tab)
v  <- sqrt(unname(ct$statistic) / (n * (min(dim(tab)) - 1)))   # Cramer's V

if (any(ct$expected < 5)) {
  cat("\nWARNING: some expected counts are below 5. Use Fisher's exact test instead:\n")
  print(fisher.test(tab))
}

result <- if (ct$p.value < .05) "a significant association" else "no significant association"
cat("\nAPA results sentence:\n\n")
cat(sprintf("A chi-square test of independence showed %s between %s and %s, \u03c7\u00b2(%d, N = %d) = %s, %s, Cram\u00e9r's V = %s.\n\n",
            result, var1, var2, unname(ct$parameter), n,
            f2(ct$statistic), apa_p(ct$p.value), nolz(v)))

# Need all 12 common tests (ANOVA, Mann-Whitney, regression ...) in R and SPSS? Free:
# https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github
