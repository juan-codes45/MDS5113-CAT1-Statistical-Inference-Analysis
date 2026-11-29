# =====================================================================
# QUESTION 6
# With rmr, plot metabolic rate versus body weight, fit a linear
# regression, predict metabolic rate at 70 kg, and give a 95% confidence
# interval for the slope.
# =====================================================================
cat("\n\n==================== QUESTION 6 ====================\n")

# ---- Step 6.1: Look at the data ----
cat("\n-- Step 6.1: Structure of 'rmr' --\n")
str(rmr)
print(head(rmr))
print(summary(rmr))

# ---- Step 6.2: Scatter plot ----
q6_scatter <- function() {
  plot(metabolic.rate ~ body.weight, data = rmr, pch = 19, col = "blue",
       main = "Metabolic rate vs body weight",
       xlab = "Body weight (kg)", ylab = "Metabolic rate")
}
show_and_save("Q6_scatter", q6_scatter)

# ---- Step 6.3: Fit the linear model ----
cat("\n-- Step 6.3: Linear regression --\n")
q6_fit <- lm(metabolic.rate ~ body.weight, data = rmr)
print(summary(q6_fit))
cat("\nFitted equation: metabolic.rate = ",
    round(coef(q6_fit)[1], 3), " + ",
    round(coef(q6_fit)[2], 3), " x body.weight\n", sep = "")

# ---- Step 6.4: Plot with fitted line and confidence band ----
q6_fitplot <- function() {
  plot(metabolic.rate ~ body.weight, data = rmr, pch = 19, col = "blue",
       main = "Fitted regression line with 95% CI band",
       xlab = "Body weight (kg)", ylab = "Metabolic rate")
  grid_w <- data.frame(body.weight = seq(min(rmr$body.weight),
                                         max(rmr$body.weight), length.out = 100))
  ci <- predict(q6_fit, grid_w, interval = "confidence")
  pi <- predict(q6_fit, grid_w, interval = "prediction")
  lines(grid_w$body.weight, ci[, "fit"], col = "red", lwd = 2)
  lines(grid_w$body.weight, ci[, "lwr"], col = "red", lty = 2)
  lines(grid_w$body.weight, ci[, "upr"], col = "red", lty = 2)
  lines(grid_w$body.weight, pi[, "lwr"], col = "darkgreen", lty = 3)
  lines(grid_w$body.weight, pi[, "upr"], col = "darkgreen", lty = 3)
  legend("topleft", c("Fit", "95% CI (mean)", "95% prediction"),
         col = c("red", "red", "darkgreen"), lty = c(1, 2, 3), bty = "n")
}
show_and_save("Q6_fit_with_bands", q6_fitplot)

# ---- Step 6.5: Predicted metabolic rate at 70 kg ----
cat("\n-- Step 6.5: Prediction at body weight = 70 kg --\n")
new70 <- data.frame(body.weight = 70)
q6_pred_ci <- predict(q6_fit, new70, interval = "confidence", level = 0.95)
q6_pred_pi <- predict(q6_fit, new70, interval = "prediction", level = 0.95)
cat("Point estimate and 95% CI for the MEAN metabolic rate at 70 kg:\n")
print(q6_pred_ci)
cat("95% prediction interval for an INDIVIDUAL at 70 kg:\n")
print(q6_pred_pi)

# ---- Step 6.6: 95% confidence interval for the slope ----
cat("\n-- Step 6.6: 95% CI for the slope --\n")
q6_ci <- confint(q6_fit, "body.weight", level = 0.95)
print(q6_ci)

# ---- Step 6.7: Model diagnostics ----
q6_diag <- function() {
  par(mfrow = c(2, 2)); plot(q6_fit); par(mfrow = c(1, 1))
}
show_and_save("Q6_diagnostics", q6_diag)

# ---- Step 6.8: Interpretation ----
cat("\n-- Step 6.8: Interpretation --\n")
q6_sum <- summary(q6_fit)
cat(sprintf("Slope = %.3f (95%% CI %.3f to %.3f); p = %.4g\n",
            coef(q6_fit)[2], q6_ci[1], q6_ci[2],
            q6_sum$coefficients[2, 4]))
cat(sprintf("R-squared = %.3f\n", q6_sum$r.squared))
cat(sprintf("Predicted metabolic rate at 70 kg = %.1f (95%% CI %.1f to %.1f)\n",
            q6_pred_ci[1], q6_pred_ci[2], q6_pred_ci[3]))
