# insurance-claims-analysis

# Insurance Claims Analysis and Predictive Modelling

**Statistical analysis, predictive modelling and forecasting of insurance claims using R.**

## 1. Project Overview

This project investigates insurance claims data using statistical analysis and predictive modelling techniques in R.

The analysis focuses on understanding the distribution of insurance charges, examining relationships between policyholder characteristics and insurance costs, investigating claim frequency, and developing statistical models to estimate insurance claim amounts.

The dataset contains policy-level information, including age, BMI, smoking status, province, insurance plan, number of children, exposure, claim count and insurance charges.

## 2. Research Questions

The project aims to answer the following questions:

1. What are the general characteristics and distribution of insurance charges?
2. How are age, BMI, smoking status, sex, province, insurance plan and number of children associated with insurance charges?
3. Which policyholder characteristics are associated with differences in claim frequency?
4. Does insurance exposure influence observed claim frequency?
5. Can statistical models predict insurance charges using policyholder characteristics?
6. Which statistical modelling approach provides the most reliable predictions?

## 3. Statistical Methodology

The analysis will employ the following statistical techniques:

- Exploratory Data Analysis (EDA)
- Descriptive Statistics
- Distribution and Outlier Analysis
- Correlation Analysis
- Hypothesis Testing
- Analysis of Variance (ANOVA)
- Poisson Regression
- Negative Binomial Regression
- Multiple Linear Regression
- Generalised Linear Models (GLMs)
- Model Diagnostics and Validation
- Predictive Model Comparison

## 4. Dataset Description

The dataset contains the following variables:

| Variable | Description |
|---|---|
| `Policy_ID` | Unique policy identifier |
| `Age` | Age of the policyholder |
| `Sex` | Sex of the policyholder |
| `BMI` | Body Mass Index |
| `Smoker` | Smoking status |
| `Province` | Policyholder's province |
| `Plan` | Insurance plan type |
| `Children` | Number of children/dependants |
| `Exposure` | Insurance exposure |
| `ClaimCount` | Number of claims recorded |
| `Charges` | Insurance charges |

## 5. Tools and Technologies

- **Programming Language:** R
- **Development Environment:** RStudio
- **Version Control:** Git and GitHub
- **Statistical Analysis:** R statistical modelling packages
- **Data Visualisation:** R visualisation packages

## 6. Project Objectives

The ultimate objective is to demonstrate the practical application of statistical methods to insurance data, identify meaningful patterns and relationships, evaluate predictive models, and communicate findings from an actuarial and risk analytics perspective.
## 7. Descriptive Statistics
The numerical descriptive statistics indicate that policyholders have a mean age of 45.94 years and a mean BMI of 27.69. ClaimCount has a mean of 2 and a median of 1, suggesting that the distribution may be influenced by policyholders with relatively high claim counts. Similarly, Charges has a mean of 42,005 compared with a median of 11,470, suggesting substantial variation in claim costs and a potentially right-skewed distribution. Exposure has a mean of 0.91, with most policyholders having an exposure of 1.

The categorical distributions show that females account for 52.04% of policyholders, while smokers represent 21.52%. Gauteng has the largest geographical representation at 37.89%. Standard is the most common insurance plan, accounting for 47.72% of policyholders.

## 8.Preliminary observations: Extreme values
**Two observations were identified during the initial data inspection:**
- **1. Highest charges:** A 44-year-old male smoker from the Western Cape recorded approximately 4.77 million in charges, with five claims. One possible explanation is the type of insurance plan held, as differences in coverage and benefits may contribute to variations in total charges.
- **2. Highest claim count:** An 85-year-old female non-smoker from Gauteng recorded 62 claims, with charges of approximately 998,573. Possible explanations could include age-related risk factors and accumulated claims over a longer insurance period. However, age alone does not establish policy duration, making the exposure variable important for further investigation.

## 9. Understanding of insurance portfolio
<img width="1329" height="586" alt="image" src="https://github.com/user-attachments/assets/fa9c4993-2d7c-4d79-b7e0-cb31667e84d4" />
To complement the statistical analysis, I developed an interactive dashboard using Tableau to communicate key findings from the insurance claims dataset.

The dashboard provides an overview of the insurance portfolio through:

- **Key Performance Indicators (KPIs):** Total exposure, charges, claim frequency and pure premium.
- **Geographical Risk Analysis:** A map showing the distribution of insurance exposure across provinces.
- **Risk Matrix:** A comparison of claim frequency and claim severity across insurance plans.
- **Demographic Analysis:** Comparison of pure premiums across age groups and sex.
- **Plan Risk Analysis:** Comparison of insurance plans based on pure premium.

The dashboard demonstrates how statistical analysis can be translated into visual insights to support insurance risk assessment and decision-making.
## Outlier Investigation: Sensitivity Analysis
A sensitivity analysis was conducted to assess the influence of two previously flagged observations on the Pearson correlation between Charges and ClaimCount. The Pearson correlation using the complete dataset was 0.6041. After temporarily excluding the two flagged observations, the correlation increased to 0.6133. The difference of approximately 0.0092 indicates that the two observations have limited combined influence on the overall linear association between the variables. Based on these findings, both observations were retained for the subsequent analysis. No evidence currently establishes that these records are invalid or erroneous. Their retention also avoids unnecessarily excluding potentially genuine high-risk insurance outcomes.

Further model-specific influence diagnostics may be conducted during predictive modelling.
## 10. Project Status

**Status:** In Development

Further analysis, statistical modelling and predictive evaluation will be documented as the project progresses.
