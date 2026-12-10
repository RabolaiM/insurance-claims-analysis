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
## Fitted Models: Claim Frequency and Claim Amounts

This stage of the analysis focuses on modelling insurance claim frequency and claim amounts using Generalised Linear Models (GLMs). Three model specifications were considered: Poisson regression, Negative Binomial regression and Gamma regression with a log link.

The models were fitted using the complete dataset. A sensitivity analysis was also conducted by excluding two previously flagged extreme observations to assess whether they materially influenced the estimated model coefficients.

### 1. Claim Frequency Modelling

Claim frequency was modelled using `ClaimCount` as the response variable. The explanatory variables included:

- Age
- Sex
- BMI
- Smoking status
- Province
- Insurance plan
- Number of children

An exposure offset was included to account for differences in policy exposure.

**Poisson Regression**

The Poisson model was fitted as the initial claim frequency model. Its Pearson dispersion statistic was approximately **1.638**, indicating overdispersion in the observed claim counts.

This suggests that the standard Poisson assumption of equal conditional mean and variance may not adequately represent the variability in the data.

**Negative Binomial Regression**

A Negative Binomial model was subsequently fitted to account for the observed overdispersion.

The estimated dispersion parameter (theta) was approximately **3.20**, supporting the use of a model that allows for additional variation in claim frequency.

The Negative Binomial model also achieved a lower AIC than the Poisson model, indicating a better relative fit among the two candidate frequency models.

| Frequency model | AIC |
|---|---:|
| Poisson | 332,526.3 |
| Negative Binomial | 313,818.3 |

Based on these initial results, the Negative Binomial model is the preferred candidate for modelling claim frequency.

**Observed and fitted mean claim frequency**

The observed mean claim count was approximately **2.0001**.

The fitted mean claim counts were:

- Poisson: 2.0001
- Negative Binomial: 1.9946

Both models reproduce the overall average claim frequency reasonably closely. However, matching the overall mean alone does not establish that a model adequately captures the full distribution of claim counts.

### 2. Claim Amount Modelling

A Gamma GLM with a log link was fitted to investigate the relationship between insurance charges and the explanatory variables.

The response variable was `Charges`, with `ClaimCount`, Age, Sex, BMI, Smoking status, Province, Insurance plan, Children and Exposure included as explanatory variables.

Since the Gamma distribution requires strictly positive response values, observations with zero charges were excluded from this model.

Of the 100,000 observations:

- Positive charges: 62,622
- Zero charges: 37,378

Consequently, this model estimates relationships with claim amounts **conditional on positive charges**. It does not model the probability of a policyholder having zero charges.

The fitted Gamma model produced an AIC of approximately **1,488,349** and a dispersion parameter of approximately **1.519**.

The estimated coefficient for `ClaimCount` was approximately **0.2208**, indicating a positive association between claim frequency and expected charges, conditional on the other variables in the model.

The model also identified positive associations between charges and variables such as Age, BMI and Smoking status. These are model-based associations and should not be interpreted as causal effects.

### 3. Sensitivity Analysis

To investigate the influence of the two flagged observations, all three model specifications were refitted after excluding those records.

The resulting coefficient estimates were very similar to those obtained from the complete dataset.

For example:

| Model coefficient | Complete dataset | Sensitivity dataset |
|---|---:|---:|
| Poisson: Age | 0.025737 | 0.025687 |
| Negative Binomial: Age | 0.024541 | 0.024520 |
| Gamma: ClaimCount | 0.220819 | 0.220772 |
| Gamma: Age | 0.009981 | 0.009970 |

These small differences suggest that the two flagged observations have limited influence on the estimated coefficients considered.

The complete dataset was therefore retained as the primary dataset, while the reduced dataset was used for sensitivity analysis.

### 4. Initial Modelling Conclusions

The initial modelling results indicate that:

1. The Poisson model exhibits overdispersion, suggesting that its variance assumptions may be inadequate for the observed claim frequency.
2. The Negative Binomial model provides a better initial fit than the Poisson model based on AIC.
3. The Gamma GLM provides an initial framework for modelling positive insurance charges.
4. Excluding the two flagged observations produces very similar coefficient estimates, supporting the decision to retain them in the primary analysis.
### Frequency Model Diagnostics
Simulation-based residual diagnostics were conducted using the DHARMa package to assess the distributional fit of the Poisson and Negative Binomial frequency models.

#### Poisson model

The Poisson model showed substantial evidence of inadequate distributional fit. The uniformity test was significant (p < 0.001), while the dispersion statistic was 2.3249 (p < 0.001), indicating considerable overdispersion. The outlier test also identified substantially more extreme residuals than expected (1,555 observed compared with approximately 200 expected).

#### Negative Binomial model

The Negative Binomial model showed a considerable improvement. Its residual uniformity test was not significant (p = 0.6024), suggesting no detectable departure from the expected uniform residual distribution. The dispersion statistic decreased to 1.0355, although the test remained statistically significant (p = 0.002). The outlier test identified 241 extreme residuals compared with approximately 200 expected (p = 0.0046).

#### Interpretation

The findings support the Negative Binomial distribution over the Poisson distribution for modelling claim frequency. Although the Negative Binomial model substantially reduced the dispersion and number of extreme residuals, some evidence of residual lack of fit remained.

The outlier test used DHARMa's default binomial approach. Its results should therefore be interpreted cautiously for integer-valued count data.
#### Poisson diagnostics
<img width="978" height="596" alt="image" src="https://github.com/user-attachments/assets/546abe5c-f4f6-46e3-9a4e-4ce8680ec38b" />
The diagnostic plots reveal substantial departures from the expected residual behaviour, supporting the evidence of overdispersion identified during initial model assessment.

#### Negative Binomial diagnostics
<img width="979" height="598" alt="image" src="https://github.com/user-attachments/assets/de20f19b-371f-442e-9dcc-e145b02e5d91" />
The Negative Binomial model demonstrates improved residual behaviour compared with Poisson, although some evidence of residual dispersion and extreme observations remains.

#### Gamma Diagnostics
<img width="1010" height="595" alt="image" src="https://github.com/user-attachments/assets/1d2a45b7-31ca-4698-8a75-3ed38c4b1c8a" />
The DHARMa diagnostic plots revealed substantial departures from the expected residual behaviour. The Q-Q plot showed a pronounced deviation from the expected 45-degree reference line, particularly across the middle portion of the residual distribution. The residual-versus-predicted plot also displayed a systematic pattern rather than the expected random scatter.

These patterns suggest that the Gamma model does not adequately capture the distributional characteristics of positive policyholder charges. Consequently, its current specification requires further investigation before it can be considered suitable for predictive use.

#### Investigating Nonlinear Relationships
<img width="1009" height="589" alt="image" src="https://github.com/user-attachments/assets/366a7741-3ea7-47b6-b86b-c8ffa356c710" />
Exploratory plots of Charges against Age, BMI and ClaimCount revealed a strong concentration of observations at lower charge values, with a smaller number of observations extending considerably higher.

The plots highlighted the highly skewed nature of policyholder charges and suggested that simple linear relationships may not adequately capture the underlying patterns.

These observations motivated further investigation using Generalized Additive Models (GAMs), which allow nonlinear effects of continuous predictors to be modelled through smooth functions.

The GAM approach will be evaluated to determine whether greater flexibility improves model fit and predictive performance.

#### Investigation of Influential Observations
<img width="1016" height="605" alt="image" src="https://github.com/user-attachments/assets/8db79274-2f3c-419d-afac-51083ad25fbb" />
The plot shows the deviance residuals of the ten most influential observations identified using Cook's distance in the Gamma GLM. All ten observations have large positive deviance residuals, indicating that the model substantially underpredicts their observed charges.

This suggests that the Gamma GLM struggles to adequately capture certain high-cost policyholders and may not fully represent the upper-tail behaviour of the charges distribution. Although these observations contribute to the model's lack of fit, they were retained because there was insufficient evidence to classify them as erroneous data points.

Alternative approaches were also investigated, including lognormal regression on positive charges and a Tweedie Generalized Additive Model (GAM) fitted to the full dataset. However, these models also exhibited unsatisfactory residual diagnostic patterns, suggesting that the challenges extend beyond the choice of a single response distribution.

**Conclusion:** The results indicate that modelling policyholder charges is more challenging than modelling claim frequency. Further investigation is required into the underlying data structure, predictor relationships and distributional assumptions before selecting an appropriate final model.

### 5. Limitations and Further Work

These results represent an initial modelling stage. Further investigation is required before drawing final conclusions about model adequacy and predictive performance.

The next steps include:

- Residual analysis and model diagnostics.
- Assessing the distributional fit of the frequency models.
- Evaluating Gamma model assumptions and residual dispersion.
- Investigating the large proportion of policies with zero charges, potentially using a two-part modelling approach.
- Comparing predictive performance using an appropriate validation dataset.

**Note:** The exposure offset assumes that `Exposure` represents an appropriate measure of time at risk. This assumption should be verified against the dataset documentation.
:::
## 10. Project Status

**Status:** In Development

Further analysis, statistical modelling and predictive evaluation will be documented as the project progresses.
