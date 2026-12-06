################################################################################
# Evaluate classifier performance from a species evaluation dataset
# Author: Giordano Jacuzzi, 2026
# 
## ---- perf-setup ----
#
## CONFIG:
threshold = 0.5 # Threshold to evaluate
################################################################################

source(here("demos", "setup.R"))

# Species evaluation data
eval_data = tibble()

# Example: Simulate species data for demonstration (replace `eval_data` with your own species validation data)
{
  eval_data = simulate_eval_data(n = 500)
  label = "Simulated species"
}

# Check data validity
stopifnot(all(unique(eval_data$presence) %in% c(0, 1)))

head(eval_data)

# Transform confidence scores to logit scale
eval_data = eval_data %>% mutate(score_logit = sapply(score, conf_to_logit))

# Visualize score distributions for present vs absent examples
plt = ggplot(eval_data, aes(x = score, fill = factor(presence, levels = c(0, 1), labels = c("Absent", "Present")))) +
  geom_histogram(binwidth = 0.05, boundary = 0, position = "identity", alpha = 0.6) +
  scale_x_continuous(limits = c(0, 1)) +
  labs(title = paste(label, "score distributions"), x = "Score", y = "Count", fill = NULL); print(plt)

# Performance metrics for a single score threshold
perf_at = function(t, score, presence) {
  
  # Sample size for true/false positive/negative
  tp = sum(score >= t & presence == 1)
  fp = sum(score >= t & presence == 0)
  fn = sum(score <  t & presence == 1)
  tn = sum(score <  t & presence == 0)
  
  # Precision: of the predictions I keep, how many are correct?
  precision = if (tp + fp > 0) tp / (tp + fp) else NA
  
  # Recall (sensitivity): of the true vocalizations, how many did I detect?
  recall = tp / (tp + fn)
  fpr    = fp / (fp + tn)
  
  # F1 score (harmonic mean of precision and recall)
  f1 = if (!is.na(precision) && (precision + recall) > 0) {
    2 * precision * recall / (precision + recall)
  } else NA

  tibble(threshold = t, tp, fp, fn, tn, precision, recall, fpr, f1)
}

# Performance at the configured threshold
perf_at_threshold = perf_at(threshold, eval_data$score, eval_data$presence)
print(perf_at_threshold)

## ---- perf-threshold-plot ----
# Plot precision (solid) and recall (dashed) as a function of threshold

# Performance across the full range of thresholds
perf_sweep = seq(0, 1, by = 0.01) %>%
  map(perf_at, score = eval_data$score, presence = eval_data$presence) %>%
  list_rbind()

# Figure: precision (solid) and recall (dashed) as a function of threshold
plt = perf_sweep %>%
  select(threshold, Precision = precision, Recall = recall) %>%
  pivot_longer(-threshold, names_to = "metric", values_to = "value") %>%
  ggplot(aes(x = threshold, y = value, linetype = metric)) +
  geom_line(na.rm = TRUE) +
  scale_linetype_manual(values = c(Precision = "solid", Recall = "dashed")) +
  scale_x_continuous(limits = c(0, 1), breaks = seq(0, 1, 0.1)) +
  scale_y_continuous(limits = c(0, 1)) +
  labs(title = paste(label, "precision and recall by threshold"),
       x = "Threshold", y = "Score", linetype = NULL) +
  theme(legend.position = "bottom"); print(plt)

# Calculate PR AUC and ROC AUC of classifier (from raw scores). Note that ROC AUC can appear optimistic when absences outnumber presences. Prefer PR or "average precision" for evaluation.
auc_pr = PRROC::pr.curve(scores.class0 = subset(eval_data, presence == 1) %>% pull(score_logit),
                         scores.class1 = subset(eval_data, presence == 0) %>% pull(score_logit))$auc.integral

auc_roc = PRROC::roc.curve(scores.class0 = subset(eval_data, presence == 1) %>% pull(score_logit),
                           scores.class1 = subset(eval_data, presence == 0) %>% pull(score_logit))$auc

message("PR-AUC ", round(auc_pr,3), ", ROC-AUC ", round(auc_roc,3))

baseline = mean(eval_data$presence) # Baseline PR AUC of a no-skill classifier (prevalence)

## ---- perf-auc-plot ----
# Figure: PR curve, with the area under it shaded and the configured threshold marked
pr = PRROC::pr.curve(scores.class0 = subset(eval_data, presence == 1) %>% pull(score_logit),
                     scores.class1 = subset(eval_data, presence == 0) %>% pull(score_logit),
                     curve = TRUE)
pr_curve = tibble(recall = pr$curve[, 1], precision = pr$curve[, 2])

plt = ggplot(pr_curve, aes(x = recall, y = precision)) +
  geom_path() +
  geom_hline(yintercept = baseline, linetype = "dashed", color = "gray50") +
  coord_equal(xlim = c(0, 1), ylim = c(0, 1)) +
  labs(title = paste(label, "precision-recall curve"),
       subtitle = paste0("PR-AUC = ", round(auc_pr, 3),
                         " (Dashed line: no-skill baseline (", round(baseline, 3), ")"),
       x = "Recall", y = "Precision"); print(plt)

## ---- perf-auc-example ----
# Example figure: PR curve of a good classifier versus a poor one
{
  # Simulate scores where presences and absences are separated by `separation` on the logit scale
  sim_scores = function(n, baseline, separation) {
    presence = rbinom(n, 1, baseline)
    score = plogis(rnorm(n, mean = ifelse(presence == 1, separation / 2, -separation / 2)))
    tibble(score, presence)
  }
  
  set.seed(1)
  example_curves = list(
    Good = sim_scores(1000, baseline, separation = 4),
    Poor = sim_scores(1000, baseline, separation = 1)
  ) %>%
    imap(function(d, name) {
      pr_ex = PRROC::pr.curve(scores.class0 = d$score[d$presence == 1],
                              scores.class1 = d$score[d$presence == 0], curve = TRUE)
      tibble(recall = pr_ex$curve[, 1], precision = pr_ex$curve[, 2],
             classifier = sprintf("%s (PR-AUC = %.2f)", name, pr_ex$auc.integral))
    }) %>%
    list_rbind()
  
  plt = ggplot(example_curves, aes(x = recall, y = precision, color = classifier)) +
    geom_path() +
    geom_hline(yintercept = baseline, linetype = "dashed", color = "gray50") +
    coord_equal(xlim = c(0, 1), ylim = c(0, 1)) +
    labs(title = "Precision-recall curves: good vs poor classifier",
         subtitle = "Dashed line: no-skill baseline",
         x = "Recall", y = "Precision", color = NULL) +
    scale_color_manual(values = c("#00BFC4", "#F8766D")) +
    theme(legend.position = "bottom"); print(plt) 
}
