# ============================================================
# Project: Statistical Modelling of Health Insurance Claims
# Script: 01_data_import_and_quality.R
# Purpose: Data import, structure and quality assessment
# ============================================================

# 1. Load packages
library(readr)
library(dplyr)
options(scipen=999)

# Import dataset

insurance_data <- read_csv("data/synthetic_health_insurance_data.csv")
View(insurance_data)

# Dataset structure

summary(insurance_data)

#  Check missing values

colSums(is.na(insurance_data))

# Check duplicate observations

sum(duplicated(insurance_data))
sum(duplicated(insurance_data$Policy_ID))

# Inspect flagged extreme observations

flagged_policies <- insurance_data |>
  dplyr::filter(
    Policy_ID %in% c("P0059437", "P0094906")
  ) |>
  dplyr::select(
    Policy_ID, Age, Sex, BMI, Smoker, Province,
    Plan, Children, Exposure, ClaimCount, Charges
  )

print(flagged_policies)
