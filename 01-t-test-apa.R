# Free example 1: Independent-samples t-test (Welch) + APA results sentence
# Works with base R only. No packages needed.
# Example data: R's built-in ToothGrowth (tooth length by supplement type, OJ vs VC).
# To use your own data, change the 3 lines under "YOUR SETTINGS".

# ---- YOUR SETTINGS ----------------------------------------------------------
dat     <- ToothGrowth   # your data, e.g. dat <- read.csv("mydata.csv")
outcome <- "len"         # column with the numeric outcome
group   <- "supp"        # column with the 2 groups

# ---- ANALYSIS (no need to edit) ---------------------------------------------
f2    <- function(x) sprintf("%.2f", x)
apa_p <- function(p) if (p < .001) "p < .001" else paste0("p = ", sub("^0", "", sprintf("%.3f", p)))

ok <- !is.na(dat[[outcome]]) & !is.na(dat[[group]])
y  <- dat[[outcome]][ok]
g  <- factor(dat[[group]][ok])
if (nlevels(g) != 2) stop("The group column must have exactly 2 groups.")
lv <- levels(g)
y1 <- y[g == lv[1]]
y2 <- y[g == lv[2]]
n1 <- length(y1)
n2 <- length(y2)

tt <- t.test(y1, y2)   # Welch's t-test: does not assume equal variances
sp <- sqrt(((n1 - 1) * var(y1) + (n2 - 1) * var(y2)) / (n1 + n2 - 2))
d  <- (mean(y1) - mean(y2)) / sp   # Cohen's d with the pooled SD

result <- if (tt$p.value < .05) "differed significantly" else "did not differ significantly"
cat("\nAPA results sentence:\n\n")
cat(sprintf(paste0("A Welch's t-test showed that %s %s between the %s group (M = %s, SD = %s, n = %d) ",
                   "and the %s group (M = %s, SD = %s, n = %d), t(%s) = %s, %s, ",
                   "mean difference = %s, 95%% CI [%s, %s], Cohen's d = %s.\n\n"),
            outcome, result,
            lv[1], f2(mean(y1)), f2(sd(y1)), n1,
            lv[2], f2(mean(y2)), f2(sd(y2)), n2,
            f2(tt$parameter), f2(tt$statistic), apa_p(tt$p.value),
            f2(mean(y1) - mean(y2)), f2(tt$conf.int[1]), f2(tt$conf.int[2]), f2(d)))

# Tip: also look at a boxplot before you trust the numbers.
boxplot(y ~ g, xlab = group, ylab = outcome)

# Need all 12 common tests (ANOVA, Mann-Whitney, regression ...) in R and SPSS? Free:
# https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github
