# =====================================================================
# QUESTION 2
# In vitcap, use a t test to compare vital capacity for the two groups.
# Calculate a 99% confidence interval for the difference. Why may the
# comparison be misleading?
# =====================================================================
cat("\n\n==================== QUESTION 2 ====================\n")

# ---- Step 2.1: Look at the data ----
cat("\n-- Step 2.1: Structure of 'vitcap' --\n")
str(vitcap)
print(head(vitcap))
vit <- vitcap
vit$group <- factor(vit$group)
cat("\nGroup sizes:\n"); print(table(vit$group))

# If more than two groups are present, keep only the first and last
# groups (e.g. 1 = exposed, 3 = not exposed) so we compare TWO groups.
if (nlevels(vit$group) > 2) {
  keep <- levels(vit$group)[c(1, nlevels(vit$group))]
  vit  <- droplevels(subset(vit, group %in% keep))
  cat("More than 2 groups found; comparing groups:", keep, "\n")
}

# ---- Step 2.2: Descriptive statistics by group ----
cat("\n-- Step 2.2: Descriptives by group --\n")
cat("Mean vital capacity by group:\n")
print(tapply(vit$vital.capacity, vit$group, mean))
cat("SD vital capacity by group:\n")
print(tapply(vit$vital.capacity, vit$group, sd))

# ---- Step 2.3: Plot the comparison ----
q2_plots <- function() {
  par(mfrow = c(1, 2))
  boxplot(vital.capacity ~ group, data = vit, col = c("tomato", "lightblue"),
          main = "Vital capacity by group", xlab = "Group",
          ylab = "Vital capacity")
  boxplot(age ~ group, data = vit, col = c("tomato", "lightblue"),
          main = "Age by group", xlab = "Group", ylab = "Age")
  par(mfrow = c(1, 1))
}
show_and_save("Q2_boxplots", q2_plots)

# ---- Step 2.4: Two-sample t test with 99% confidence interval ----
cat("\n-- Step 2.4: Welch two-sample t test (99% CI) --\n")
q2_t <- t.test(vital.capacity ~ group, data = vit, conf.level = 0.99)
print(q2_t)

cat("\n-- Step 2.4b: Pooled-variance version (var.equal = TRUE) --\n")
q2_t_eq <- t.test(vital.capacity ~ group, data = vit,
                  var.equal = TRUE, conf.level = 0.99)
print(q2_t_eq)

# ---- Step 2.5: Why might the result be misleading? Check AGE ----
cat("\n-- Step 2.5: Is age a confounder? --\n")
cat("Mean age by group:\n"); print(tapply(vit$age, vit$group, mean))
q2_age <- t.test(age ~ group, data = vit)
print(q2_age)

q2_scatter <- function() {
  plot(vital.capacity ~ age, data = vit, pch = 19,
       col = c("tomato", "blue")[as.integer(vit$group)],
       main = "Vital capacity vs age, by group",
       xlab = "Age", ylab = "Vital capacity")
  legend("topright", legend = levels(vit$group), pch = 19,
         col = c("tomato", "blue"), title = "Group", bty = "n")
  abline(lm(vital.capacity ~ age, data = vit), lty = 2)
}
show_and_save("Q2_vitalcap_vs_age", q2_scatter)

cat("\nCorrelation between age and vital capacity:",
    round(cor(vit$age, vit$vital.capacity), 3), "\n")

# ---- Step 2.6: Age-adjusted comparison (shows the group effect after age) ----
cat("\n-- Step 2.6: Regression adjusting for age --\n")
q2_lm <- lm(vital.capacity ~ group + age, data = vit)
print(summary(q2_lm))
print(confint(q2_lm, level = 0.99))

# ---- Step 2.7: Interpretation ----
cat("\n-- Step 2.7: Interpretation --\n")
cat(sprintf("Unadjusted: t = %.3f, df = %.1f, p = %.4g\n",
            q2_t$statistic, q2_t$parameter, q2_t$p.value))
cat(sprintf("99%% CI for the difference in means: (%.3f, %.3f)\n",
            q2_t$conf.int[1], q2_t$conf.int[2]))
cat("WHY THE COMPARISON MAY BE MISLEADING:\n",
    " 1. The groups may differ in AGE (see Step 2.5), and vital capacity\n",
    "    declines with age, so age CONFOUNDS the group comparison.\n",
    " 2. The samples are small, so normality/equal-variance assumptions\n",
    "    are hard to verify.\n",
    " 3. A raw t test ignores age; the adjusted model (Step 2.6) is more\n",
    "    appropriate.\n")
