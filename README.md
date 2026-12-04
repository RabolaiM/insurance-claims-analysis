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

## 7.Preliminary observations: Extreme values
**Two observations were identified during the initial data inspection:**
- **1. Highest charges:** A 44-year-old male smoker from the Western Cape recorded approximately 4.77 million in charges, with five claims.
- **2. Highest claim count:** An 85-year-old female non-smoker from Gauteng recorded 62 claims, with charges of approximately 998,573.
## 8. Areas of Investigation

**During the initial data exploration, particular attention will be given to:**

- **Extreme claim costs:** Investigating whether insurance plan type and other policyholder characteristics are associated with unusually high charges.
- **High claim frequency:** Exploring the relationship between claim frequency, age and policy exposure.
- **Exposure-adjusted frequency:** Assessing whether differences in the time insured help explain variations in observed claim counts.
- **Potential anomalies:** Identifying unusual observations and investigating their validity before deciding whether data treatment is necessary.

These investigations will help guide the selection of appropriate statistical models for claim frequency and claim costs.

## 9. Project Status

**Status:** In Development

Further analysis, statistical modelling and predictive evaluation will be documented as the project progresses.
