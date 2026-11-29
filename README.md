# Statistical-Inference-Cat-One

## Course
Mathematical Statistics and Data Analytics / Statistical Inference for Data
Science (MDA 5201 / MDS 5113), CAT ONE.

## Questions covered
1. `react` - normality and a one-sample t test for a mean of zero.
2. `vitcap` - comparison of vital capacity for two groups, a 99% confidence
   interval for the difference, and possible confounding.
3. `intake` - graphical checks of paired t-test assumptions.
6. `rmr` - metabolic rate versus body weight, linear regression, prediction
   at 70 kg, and a 95% confidence interval for the slope.
8. `malaria` - log-transformed antibody level versus age and peculiar features.

All data come from the `ISwR` R package.

## Install requirements
```r
install.packages("ISwR")
```

## Run
Open the project folder in VS Code and run:

```r
source("main.R")
```

Run `source("R/00_setup.R")` before executing an individual question file.

## Folder layout
- `R/00_setup.R` installs and loads `ISwR`, creates `plots/`, defines
  `show_and_save()`, and defines `alpha`.
- `R/q1_react.R`, `R/q2_vitcap.R`, `R/q3_intake.R`, `R/q6_rmr.R`, and
  `R/q8_malaria.R` contain the five requested question solutions.
- `main.R` sources the setup and question files in run order.
- `plots/` contains the output PNG files created automatically.
- `report/` is reserved for the Word or PDF write-up.
