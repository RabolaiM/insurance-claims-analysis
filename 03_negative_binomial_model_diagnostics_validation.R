
# ============================================================
# Project: Statistical Modelling of Health Insurance Claims
# Script: 03_negative_binomial_model_diagnostics_validation.R
# ============================================================

# Load packages and import data
library(readr)
library(tidyverse)
library(MASS)
library(DHARMa)
library(caret)
set.seed(123)

insurance_data <- read_csv("data/synthetic_health_insurance_data.csv")
View(insurance_data)

insurance_data <- insurance_data %>%
  mutate(across(c(Sex, Smoker, Province, Plan), as.factor))


# Fit Negative Binomial model

nb_model <- glm.nb(
  ClaimCount ~ Age + Sex + BMI + Smoker +
    Province + Plan + Children +
    offset(log(Exposure)),
  data = insurance_data
)

summary(nb_model)


#  Model diagnostics

set.seed(123)

nb_simulation <- simulateResiduals(
  fittedModel = nb_model,
  n = 500
)
plot(nb_simulation)
testUniformity(nb_simulation)
testDispersion(nb_simulation)
testOutliers(nb_simulation)



#  Five-fold cross-validation


folds <- createFolds(insurance_data$ClaimCount, k = 5)

oof_predictions <- data.frame()

for (i in seq_along(folds)) {
  
  train_data <- insurance_data[-folds[[i]], ]
  test_data  <- insurance_data[folds[[i]], ]
  
  nb_cv <- glm.nb(
    ClaimCount ~ Age + Sex + BMI + Smoker +
      Province + Plan + Children +
      offset(log(Exposure)),
    data = train_data
  )
  
  predictions <- predict(nb_cv, newdata = test_data,
                         type = "response")
  
  oof_predictions <- bind_rows(
    oof_predictions,
    data.frame(
      Actual = test_data$ClaimCount,
      Predicted = predictions,
      Fold = i
    )
  )
}


#  Predictive performance

fold_metrics <- oof_predictions %>%
  group_by(Fold) %>%
  summarise(
    RMSE = sqrt(mean((Actual - Predicted)^2)),
    MAE = mean(abs(Actual - Predicted)),
    Bias = mean(Predicted - Actual),
    .groups = "drop"
  )

print(fold_metrics)

colMeans(fold_metrics[, c("RMSE", "MAE", "Bias")])


#  Actual vs predicted plot

ggplot(oof_predictions, aes(x = Actual, y = Predicted)) +
  geom_point(alpha = 0.12, color = "#2878B5") +
  geom_abline(intercept = 0, slope = 1,
              linetype = "dashed", color = "red") +
  labs(
    title = "Actual vs Predicted Claim Counts",
    subtitle = "Negative Binomial Regression | 5-Fold Cross-Validation",
    x = "Actual Claim Count",
    y = "Predicted Claim Count"
  ) +
  theme_minimal()


fold_metrics %>%
  pivot_longer(
    cols = c(RMSE, MAE),
    names_to = "Metric",
    values_to = "Error"
  ) %>%
  ggplot(aes(x = factor(Fold), y = Error, fill = Metric)) +
  geom_col(position = "dodge") +
  labs(
    title = "Predictive Performance Across 5 Folds",
    x = "Fold",
    y = "Prediction Error"
  ) +
  theme_minimal()

# Actual vs Predicted Claim Counts
prediction_data <- insurance_data %>%
  mutate(Predicted = predict(nb_model, newdata = insurance_data,
                             type = "response"))

ggplot(prediction_data, aes(x = ClaimCount, y = Predicted)) +
  geom_point(alpha = 0.15, color = "#2878B5") +
  geom_abline(intercept = 0, slope = 1, linetype = "dashed",
              color = "red") +
  labs(title = "Actual vs Predicted Claim Counts",
       x = "Actual Claim Count",
       y = "Predicted Claim Count") +
  theme_minimal()

ggplot(prediction_data, aes(x = ClaimCount, y = Predicted)) +
  geom_bin2d(bins = 35) +
  scale_fill_viridis_c(name = "Number of Policies") +
  geom_abline(intercept = 0, slope = 1,
              linetype = "dashed", color = "red") +
  labs(
    title = "Actual vs Predicted Claim Counts",
    x = "Actual Claim Count",
    y = "Predicted Claim Count"
  ) +
  theme_minimal()
