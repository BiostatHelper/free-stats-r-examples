# Free example 7: Multiple linear regression + APA results sentence
# Works with base R only. No packages needed.
# Example data: R's built-in mtcars (fuel use [mpg] predicted by car weight [wt] and horsepower [hp]).

# ---- YOUR SETTINGS ----------------------------------------------------------
dat        <- mtcars              # your data, e.g. dat <- read.csv("mydata.csv")
outcome    <- "mpg"               # numeric outcome
predictors <- c("wt", "hp")       # one or more predictors

# ---- ANALYSIS (no need to edit) ---------------------------------------------
f2    <- function(x) sprintf("%.2f", x)
nolz  <- function(x) sub("^(-?)0", "\\1", sprintf("%.2f", x))   # APA: no leading zero
apa_p <- function(p) if (p < .001) "p < .001" else paste0("p = ", sub("^0", "", sprintf("%.3f", p)))

d   <- na.omit(dat[, c(outcome, predictors)])
fit <- lm(reformulate(predictors, outcome), data = d)
s   <- summary(fit)
co  <- s$coefficients
ci  <- confint(fit)
fs  <- s$fstatistic
p_model <- pf(fs[1], fs[2], fs[3], lower.tail = FALSE)

cat("\nCheck: look at the 4 diagnostic plots (residuals, Q-Q, scale-location, leverage).\n")
par(mfrow = c(2, 2)); plot(fit); par(mfrow = c(1, 1))

one <- function(v) sprintf("%s (b = %s, 95%% CI [%s, %s], t(%d) = %s, %s)",
                           v, f2(co[v, 1]), f2(ci[v, 1]), f2(ci[v, 2]),
                           as.integer(fs[3]), f2(co[v, 3]), apa_p(co[v, 4]))
sig    <- predictors[co[predictors, 4] <  .05]
nonsig <- predictors[co[predictors, 4] >= .05]

cat("\nAPA results sentence:\n\n")
cat(sprintf("A multiple linear regression was run to predict %s from %s. The model was %s, F(%d, %d) = %s, %s, and explained %s%% of the variance (R\u00b2 = %s, adjusted R\u00b2 = %s).",
            outcome, paste(predictors, collapse = " and "),
            if (p_model < .05) "significant" else "not significant",
            as.integer(fs[2]), as.integer(fs[3]), f2(fs[1]), apa_p(p_model),
            sprintf("%.1f", 100 * s$r.squared), nolz(s$r.squared), nolz(s$adj.r.squared)))
if (length(sig))    cat(paste0(" Significant predictors were ", paste(sapply(sig, one), collapse = " and "), "."))
if (length(nonsig)) cat(paste0(" Non-significant predictors were ", paste(sapply(nonsig, one), collapse = " and "), "."))
cat("\n\n")

# More tests (12 in total, R + SPSS, incl. logistic regression), free:
# https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github
