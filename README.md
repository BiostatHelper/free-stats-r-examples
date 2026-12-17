# Free R examples: run the test, get the APA sentence

Three short R scripts for students who need to **run a test and write the result in APA style**.
Base R only. No packages to install. Each script runs on R's built-in example data, so you can try it first, then change 2-3 lines for your own data.

| File | Test | Example output |
|---|---|---|
| [01-t-test-apa.R](01-t-test-apa.R) | Independent-samples t-test (Welch) + Cohen's d | *t*(55.31) = 1.92, *p* = .061, Cohen's *d* = 0.49 |
| [02-chi-square-apa.R](02-chi-square-apa.R) | Chi-square test of independence + Cramér's V (Fisher warning if needed) | χ²(1, *N* = 100) = 9.09, *p* = .003, Cramér's *V* = .30 |
| [03-correlation-apa.R](03-correlation-apa.R) | Pearson or Spearman correlation | *r*(48) = .81, 95% CI [.68, .89], *p* < .001 |

## How to use

1. Install [R](https://cran.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/) (both free).
2. Open a script in RStudio and click **Source**. You will see the APA sentence in the console.
3. For your own data: change the lines under `YOUR SETTINGS`, for example `dat <- read.csv("mydata.csv")` and the column names.

Always check the assumptions and look at your plot. A script can not decide for you if the test is the right one.

## Not sure which test you need?

Free 1-page chooser + APA result sentences (PDF): **[Which Statistical Test?](https://shopifea.gumroad.com/l/free-which-statistical-test?utm_source=github)**

## Need more tests?

These 3 scripts are a small part of my full set, which is also free: **[R scripts + SPSS syntax for 12 tests](https://shopifea.gumroad.com/l/thesis-statistics-r-spss-templates?utm_source=github)**
(paired t-test, ANOVA, repeated measures ANOVA, Mann-Whitney, Wilcoxon, Kruskal-Wallis, Friedman, Fisher, linear and logistic regression), each with the APA sentence written for you.

More: [shopifea.gumroad.com](https://shopifea.gumroad.com/?utm_source=github)

Free to use for your homework, thesis or teaching (MIT license). Questions or a bug? Open an issue.
