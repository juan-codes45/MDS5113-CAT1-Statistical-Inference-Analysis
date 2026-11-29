# =====================================================================
# QUESTION 3
# Perform graphical checks of the assumptions for a paired t test in the
# intake data set.
# =====================================================================
cat("\n\n==================== QUESTION 3 ====================\n")

# ---- Step 3.1: Look at the data ----
cat("\n-- Step 3.1: Structure of 'intake' --\n")
str(intake)
print(intake)

# ---- Step 3.2: Compute the paired differences ----
intake$diff <- intake$post - intake$pre
intake$avg  <- (intake$pre + intake$post) / 2
cat("\nSummary of differences (post - pre):\n")
print(summary(intake$diff))

# ---- Step 3.3: Graphical checks (the main requirement) ----
q3_plots <- function() {
  par(mfrow = c(2, 3))
  # (a) Pre vs post, with y = x line: are pairs related?
  plot(intake$pre, intake$post, pch = 19, main = "Pre vs Post",
       xlab = "Pre", ylab = "Post")
  abline(0, 1, lty = 2, col = "red")
  # (b) Histogram of differences
  hist(intake$diff, col = "lightblue", main = "Histogram of differences",
       xlab = "post - pre")
  # (c) Boxplot of differences (outliers?)
  boxplot(intake$diff, col = "lightblue", main = "Boxplot of differences")
  # (d) Normal Q-Q plot of differences
  qqnorm(intake$diff, main = "Q-Q plot of differences")
  qqline(intake$diff, col = "red")
  # (e) Difference vs mean (Bland-Altman style): constant spread?
  plot(intake$avg, intake$diff, pch = 19,
       main = "Difference vs mean", xlab = "(pre + post)/2",
       ylab = "post - pre")
  abline(h = mean(intake$diff), col = "red", lty = 2)
  # (f) Spaghetti plot: each subject's change
  matplot(t(as.matrix(intake[, c("pre", "post")])), type = "b", lty = 1,
          pch = 19, xaxt = "n", main = "Change within each subject",
          ylab = "Energy intake")
  axis(1, at = 1:2, labels = c("pre", "post"))
  par(mfrow = c(1, 1))
}
show_and_save("Q3_paired_assumption_plots", q3_plots, width = 1100, height = 700)

# ---- Step 3.4: Formal supporting test of normality ----
cat("\n-- Step 3.4: Shapiro-Wilk test on the differences --\n")
q3_sw <- shapiro.test(intake$diff)
print(q3_sw)

# ---- Step 3.5: Run the paired t test ----
cat("\n-- Step 3.5: Paired t test --\n")
q3_t <- t.test(intake$pre, intake$post, paired = TRUE)
print(q3_t)

# ---- Step 3.6: Interpretation ----
cat("\n-- Step 3.6: Interpretation --\n")
cat("Check the plots: Q-Q points near the line, a roughly symmetric\n",
    "histogram, no extreme boxplot outliers and no funnel shape in the\n",
    "difference-vs-mean plot support the paired t test assumptions.\n")
cat(sprintf("Shapiro-Wilk p = %.4g -> %s\n", q3_sw$p.value,
            ifelse(q3_sw$p.value > alpha,
                   "no evidence against normality of differences",
                   "evidence against normality of differences")))
cat(sprintf("Paired t test: t = %.3f, df = %d, p = %.4g\n",
            q3_t$statistic, q3_t$parameter, q3_t$p.value))
cat(sprintf("95%% CI for mean difference (pre - post): (%.2f, %.2f)\n",
            q3_t$conf.int[1], q3_t$conf.int[2]))
