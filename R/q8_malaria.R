# =====================================================================
# QUESTION 8
# In malaria, analyze log-transformed antibody level versus age, plot the
# relation, and note anything peculiar.
# =====================================================================
cat("\n\n==================== QUESTION 8 ====================\n")

# ---- Step 8.1: Look at the data ----
cat("\n-- Step 8.1: Structure of 'malaria' --\n")
str(malaria)
print(head(malaria))
print(summary(malaria))

# ---- Step 8.2: Log-transform antibody level ----
mal <- malaria
mal$logab <- log(mal$ab)
cat("\nSummary of log(ab):\n"); print(summary(mal$logab))

# ---- Step 8.3: Plot the relationship ----
q8_scatter <- function() {
  plot(logab ~ age, data = mal, pch = 19, col = "blue",
       main = "log(antibody level) vs age",
       xlab = "Age (years)", ylab = "log(antibody level)")
  lines(lowess(mal$age, mal$logab), col = "red", lwd = 2)  # smoother
  abline(lm(logab ~ age, data = mal), col = "darkgreen", lwd = 2, lty = 2)
  legend("topright", c("Lowess smoother", "Linear fit"),
         col = c("red", "darkgreen"), lty = c(1, 2), lwd = 2, bty = "n")
}
show_and_save("Q8_scatter", q8_scatter)

# Same plot coloured by malaria status (if variable 'mal' is present)
if ("mal" %in% names(mal)) {
  q8_scatter_mal <- function() {
    plot(logab ~ age, data = mal, pch = 19,
         col = ifelse(malaria$mal == 1, "red", "black"),
         main = "log(antibody) vs age (red = malaria)",
         xlab = "Age (years)", ylab = "log(antibody level)")
    legend("topright", c("Malaria", "No malaria"), pch = 19,
           col = c("red", "black"), bty = "n")
  }
  show_and_save("Q8_scatter_by_malaria", q8_scatter_mal)
}

# ---- Step 8.4: Fit a linear regression ----
cat("\n-- Step 8.4: Linear regression of log(ab) on age --\n")
q8_fit <- lm(logab ~ age, data = mal)
print(summary(q8_fit))
print(confint(q8_fit))

# ---- Step 8.5: Test malaria status ----
cat("\n-- Step 8.5: Malaria status tests --\n")
q8_mal_ttest <- t.test(logab ~ mal, data = mal)
print(q8_mal_ttest)

q8_adj_fit <- lm(logab ~ age + mal, data = mal)
cat("\nAdjusted model: log(ab) ~ age + mal\n")
print(summary(q8_adj_fit))

# ---- Step 8.6: Residual diagnostics ----
q8_diag <- function() {
  par(mfrow = c(2, 2)); plot(q8_fit); par(mfrow = c(1, 1))
}
show_and_save("Q8_diagnostics", q8_diag)

# ---- Step 8.7: Look for anything peculiar ----
cat("\n-- Step 8.7: Checks for peculiar features --\n")
min_val <- min(mal$logab, na.rm = TRUE)
n_floor <- sum(mal$logab == min_val, na.rm = TRUE)
cat(sprintf("Minimum log(ab) = %.3f; %d of %d observations sit at this minimum.\n",
            min_val, n_floor, nrow(mal)))
cat("Number of distinct log(ab) values:", length(unique(mal$logab)), "\n")
cat("Missing values per column:\n"); print(colSums(is.na(mal)))

# Does a quadratic term fit better than a straight line?
q8_quad <- lm(logab ~ age + I(age^2), data = mal)
cat("\nLinear vs quadratic model (F test):\n")
q8_curve_test <- anova(q8_fit, q8_quad)
print(q8_curve_test)

# ---- Step 8.8: Interpretation ----
cat("\n-- Step 8.8: Interpretation --\n")
q8_sum <- summary(q8_fit)
cat(sprintf("Slope for age = %.4f, p = %.4g, R-squared = %.3f\n",
            coef(q8_fit)[2], q8_sum$coefficients[2, 4], q8_sum$r.squared))
q8_adj_sum <- summary(q8_adj_fit)
q8_mal_coef <- coef(q8_adj_fit)["mal"]
q8_mal_p <- q8_adj_sum$coefficients["mal", "Pr(>|t|)"]
cat(sprintf(
  "Malaria status: Welch t-test p = %.4g; adjusted coefficient = %.4f, p = %.4g.\n",
  q8_mal_ttest$p.value, q8_mal_coef, q8_mal_p
))
if (q8_mal_p < alpha) {
  cat("Malaria status is significantly associated with log antibody level ",
      "after adjusting for age.\n", sep = "")
} else {
  cat("Malaria status may be related to log antibody level, but the evidence ",
      "is not statistically significant after adjusting for age.\n", sep = "")
}
cat("WHAT TO LOOK FOR IN THE PLOT / OUTPUT ABOVE:\n",
    sprintf(" - %d of %d observations are at the minimum log(ab); a single minimum does not establish a detection floor.\n",
            n_floor, nrow(mal)),
    " - Compare the lowess curve with the fitted line; the quadratic-model test is printed above.\n",
    " - Non-constant spread of residuals / non-normal residuals in the\n",
    "   diagnostic plots.\n",
    " If any are present, a simple straight-line fit is questionable and\n",
    " the p-value/CI should be interpreted with caution.\n")
