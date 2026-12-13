# ============================================================
# Project: Statistical Modelling of Health Insurance Claims
# Script: 04_two_part_aggregate_cost_model.R
# ============================================================

library(readr)
library(tidyverse)
library(MASS)
library(DHARMa)
library(caret)
library(mgcv)
library(mgcViz)
library(dplyr)
library(tidyr)
library(ggplot2)
library(scales)
set.seed(123)
options(scipen = 999)

insurance_data <- read_csv("data/synthetic_health_insurance_data.csv")
View(insurance_data)

insurance_data$Positive_Charges <- as.integer(
  insurance_data$Charges > 0
)
########logistic 
logistic_model <- glm(
  Positive_Charges ~ Age + Sex + BMI + Smoker +
    Province + Plan + Children,
  family = binomial(link = "logit"),
  data = insurance_data
)

summary(logistic_model)


logistic_simulation <- simulateResiduals(
  fittedModel = nb_model,
  n = 500
)
plot(logistic_simulation)
testUniformity(logistic_simulation)
testDispersion(logistic_simulation)
testOutliers(logistic_simulation)

######Tweedie GAM
positive_data <- subset(insurance_data, Charges > 0)
tweedie_gam <- gam(
  Charges ~ s(Age) + Sex + s(BMI) +
    Smoker + Province + Plan +
    s(ClaimCount) + Children + Exposure,
  family = tw(link = "log"),
  method = "REML",
  data = positive_data
)

summary(tweedie_gam)

tweedie_simulation <- simulateResiduals(
  fittedModel = tweedie_gam,
  n = 250
)

plot(tweedie_simulation)
testUniformity(tweedie_simulation)
testDispersion(tweedie_simulation)

###################
##Generate combined predictions
insurance_data$Expected_Charges <-
  predict(logistic_model, type = "response") *
  predict(tweedie_gam,
          newdata = insurance_data,
          type = "response")
# Prediction errors
RMSE <- sqrt(mean(
  (insurance_data$Charges - insurance_data$Expected_Charges)^2
))

MAE <- mean(abs(
  insurance_data$Charges - insurance_data$Expected_Charges
))

RMSE
MAE
baseline <- mean(insurance_data$Charges)

baseline_RMSE <- sqrt(mean(
  (insurance_data$Charges - baseline)^2
))

baseline_MAE <- mean(abs(
  insurance_data$Charges - baseline
))

baseline_RMSE
baseline_MAE


set.seed(123)

# five folds cross-validation, while maintaining the zero/positive charge proportions
fold_id <- integer(nrow(insurance_data))

for (y in 0:1) {
  idx <- which(insurance_data$Positive_Charges == y)
  fold_id[idx] <- sample(rep(1:5, length.out = length(idx)))
}

fold_results <- data.frame()

for (i in 1:5) {
  
  train <- insurance_data[fold_id != i, ]
  test  <- insurance_data[fold_id == i, ]
  
  # Part 1: Logistic regression
  logistic_cv <- glm(
    Positive_Charges ~ Age + Sex + BMI + Smoker +
      Province + Plan + Children,
    family = binomial(link = "logit"),
    data = train
  )
  
  # Part 2: Tweedie GAM
  tweedie_cv <- gam(
    Charges ~ s(Age) + Sex + s(BMI) +
      Smoker + Province + Plan +
      s(ClaimCount) + Children + Exposure,
    family = tw(link = "log"),
    method = "REML",
    data = subset(train, Charges > 0)
  )
  
  # Combined expected charges
  p <- predict(logistic_cv, newdata = test, type = "response")
  
  m <- predict(tweedie_cv, newdata = test, type = "response")
  
  predicted <- p * m
  
  # Performance metrics
  fold_results <- rbind(
    fold_results,
    data.frame(
      Fold = i,
      RMSE = sqrt(mean((test$Charges - predicted)^2)),
      MAE = mean(abs(test$Charges - predicted)),
      Bias = mean(predicted - test$Charges)
    )
  )
}

fold_results
colMeans(fold_results[, c("RMSE", "MAE", "Bias")])



fold_results %>%
  pivot_longer(
    cols = c(RMSE, MAE),
    names_to = "Metric",
    values_to = "Error"
  ) %>%
  ggplot(aes(x = factor(Fold), y = Error, fill = Metric)) +
  geom_col(position = "dodge") +
  labs(
    title = "Two-Part Model Performance Across Five Folds",
    x = "Validation Fold",
    y = "Prediction Error (R)"
  ) +
  theme_minimal()


fold5_check <- data.frame(
  Actual = test$Charges,
  Predicted = predicted,
  Error = predicted - test$Charges
)

fold5_check <- fold5_check[
  order(-abs(fold5_check$Error)), ]

head(fold5_check, 10)

j <- match("18996", rownames(test))

cbind(
  test[j, c("Age", "Sex", "BMI", "Smoker",
            "Province", "Plan", "ClaimCount",
            "Children", "Exposure", "Charges")],
  Probability = p[j],
  Expected_Positive_Cost = m[j],
  Combined_Prediction = predicted[j]
)

s(ClaimCount)
plot(tweedie_gam, pages = 1, shade = TRUE)


# Reshape only the 4 needed columns to keep memory usage tiny
plot_data <- insurance_data %>%
  select(Charges, Age, BMI, ClaimCount) %>%
  pivot_longer(
    cols = c(Age, BMI, ClaimCount),
    names_to = "Variable",
    values_to = "Value"
  )

