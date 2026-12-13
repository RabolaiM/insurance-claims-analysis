# ============================================================
# Project: Statistical Modelling of Health Insurance Claims
# Script: 02_exploratory_data_analysis.R
# Purpose: Exploratory Data Analysis
# ============================================================
library(readr)
library(ggplot2)
library(tidyverse)
library(patchwork)
library(scales)
options(scipen=999)

insurance_data <- read_csv("data/synthetic_health_insurance_data.csv")
View(insurance_data)

# Consistent plot theme
theme_set(
  theme_minimal(base_size = 12) +
    theme(
      plot.title = element_text(face = "bold"),
      plot.subtitle = element_text(color = "grey40"),
      panel.grid.minor = element_blank(),
      legend.position = "bottom"
    )
)

#  Descriptive statistics

summary(insurance_data)

# Categorical distributions
lapply(
  insurance_data[c("Sex", "Smoker", "Province", "Plan")],
  table
)
####  Claim frequency analysis
# Distribution
p1 <- ggplot(insurance_data, aes(x = ClaimCount)) +
  geom_histogram(
    binwidth = 1,
    fill = "#2878B5",
    color = "white"
  ) +
  scale_x_continuous(
    breaks = seq(0, 65, by = 5),
    limits = c(0, 62),
    expand = c(0, 0)
  ) +
  labs(
    title = "Distribution of Claim Counts",
    x = "Number of Claims",
    y = "Number of Policies"
  )
#Boxplot
p2 <- ggplot(insurance_data, aes(x = "", y = ClaimCount)) +
  geom_boxplot(
    fill = "#E6A23C",
    width = 0.4,
    outlier.alpha = 0.3
  ) +
  labs(
    title = "Boxplot of Claim Counts",
    x = NULL,
    y = "Number of Claims"
  )
###### 4. Aggregate claim cost analysis
##Distribution
p3 <- ggplot(insurance_data, aes(x = Charges)) +
  geom_histogram(
    bins = 60,
    fill = "#239B83",
    color = "white"
  ) +
  scale_x_continuous(
    breaks = scales::pretty_breaks(n = 7),
    labels = scales::label_number(
      scale = 1e-6,
      suffix = "M"
    )
  ) +
  labs(
    title = "Distribution of Aggregate Claim Charges",
    x = "Aggregate Charges (R millions)",
    y = "Number of Policies"
  )
##Boxplot
p4 <- ggplot(insurance_data, aes(x = "", y = Charges)) +
  geom_boxplot(
    fill = "#E6A23C",
    width = 0.4,
    outlier.alpha = 0.3
  ) +
  scale_y_continuous(
    labels = scales::label_number(
      scale = 1e-6,
      suffix = "M"
    )
  ) +
  labs(
    title = "Boxplot of Aggregate Claim Charges",
    x = NULL,
    y = "Aggregate Charges (R millions)"
  )

claim_plots <- p1 | p2

claim_plots

charge_plots <- p3 | p4

charge_plots

par(mfrow = c(1, 3))

plot(Charges ~ Age, data = insurance_data)
plot(Charges ~ BMI, data = insurance_data)
plot(Charges ~ ClaimCount, data = insurance_data)

