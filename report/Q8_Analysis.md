# Question 8: Antibody level, age, and malaria status

## Data and transformation

The `malaria` data contain 100 children aged 3–15 years. Antibody levels
(`ab`) are right-skewed (median 111, mean 311.5, maximum 2,066), so the
analysis uses their natural logarithm, `logab = log(ab)`. Twenty-seven
children (27%) are recorded as having malaria (`mal = 1`).

## Log antibody level versus age

Figure 1 plots log antibody level against age, with a LOWESS smoother and a
least-squares line. The trend is gently increasing, and the smoother broadly
follows the straight line. There is substantial scatter around the trend.

The age-only regression is

```text
log(ab) = 3.837 + 0.1035 × age
```

The estimated age slope is 0.1035 (SE 0.0395; *t*(98) = 2.62, *p* = 0.0103;
95% CI 0.025 to 0.182). On the original antibody scale, this corresponds to
an estimated increase of about 10.9% per additional year of age (95% CI
approximately 2.5% to 20.0%). The model has *R*² = 0.065 and residual
standard error 1.478: age has a statistically significant but weak
relationship with antibody level and is a poor predictor of an individual
child's level by itself.

## Malaria status and the scatter

Figure 2 colours the observations by malaria status. The malaria group tends
to have lower log antibody levels, although the groups overlap. This visual
pattern is supported by the tests:

- Welch two-sample *t*-test: mean log antibody level is 5.127 for children
  without malaria and 3.747 for children with malaria; *t* = 4.64,
  df = 52.26, *p* = 2.38 × 10⁻⁵. The 95% CI for the difference (no malaria
  minus malaria) is 0.783 to 1.976.
- After adjusting for age, the model `logab ~ age + mal` estimates a malaria
  coefficient of −1.263 (SE 0.315; *t* = −4.01, *p* = 0.000121; 95% CI
  −1.889 to −0.637). Exponentiating this coefficient gives a ratio of
  conditional geometric mean antibody levels of 0.283 (95% CI 0.151 to
  0.529): the malaria group has an estimated 71.7% lower level, conditional
  on age.

The adjusted model has *R*² = 0.198 (adjusted *R*² = 0.182). Thus malaria
status is significantly associated with antibody level in this sample and
accounts for some of the pattern, but substantial variation remains
unexplained. This is an association, not evidence that malaria causes the
difference.

## Other features and model checks

- Ages are recorded as whole years, so points align in vertical stripes.
- Only one observation is at the minimum log antibody level (0.693). This
  does not show a pile-up at a detection floor.
- Adding a quadratic age term does not improve the age-only model
  (F-test *p* = 0.914); there is no evidence here that a quadratic age trend
  fits better.
- The diagnostic plots show no strong systematic residual pattern, although
  the tails depart somewhat from the Q–Q reference line and there are
  unusual residuals. Interpret the model results with appropriate caution.

## Conclusion

Log antibody level increases modestly with age, but age alone explains only
6.5% of its variation. Malaria status is also significantly associated with
log antibody level after adjustment for age, with lower levels in the
malaria group. The broad scatter and remaining unexplained variation mean
that neither age nor malaria status alone predicts an individual child's
antibody level well.

## Figures

**Figure 1.** Log antibody level against age with LOWESS smoother and linear
fit.

![Log antibody level versus age](../plots/Q8_scatter.png)

**Figure 2.** Log antibody level against age, coloured by malaria status.

![Log antibody level by malaria status](../plots/Q8_scatter_by_malaria.png)

**Figure 3.** Diagnostic plots for the age-only linear regression.

![Age-only model diagnostic plots](../plots/Q8_diagnostics.png)
