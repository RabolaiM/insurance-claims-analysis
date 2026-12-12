# insurance-claims-analysis

# Insurance Claims Analysis and Predictive Modelling

**Statistical analysis, predictive modelling and forecasting of insurance claims using R.**

## Project Overview

This project investigates a synthetic South African health insurance portfolio using exploratory data analysis and statistical modelling techniques in R.

The study focuses on two key aspects of insurance claims experience: **claim frequency** and **aggregate claim costs**. The analysis begins by examining the distribution of claim counts and insurance charges, assessing the extent of zero claims, skewness and extreme observations, and exploring how policyholder characteristics relate to claims experience.

For claim frequency, a Negative Binomial regression model is developed to account for overdispersion in the claim count data. Policy exposure is incorporated through an offset term to account for differences in the period each policy is exposed to the risk of generating claims.

For aggregate claim costs, a two-part modelling framework is investigated to account for the substantial proportion of policies with zero charges. The first component uses logistic regression to estimate the probability of a policy generating positive aggregate claims, while the second uses a Gamma regression model to estimate expected aggregate charges conditional on positive charges. The two components are combined to obtain the unconditional expected aggregate charges at policy level.

Model development is supported by statistical diagnostics, model validation and predictive performance assessment. The project also discusses the assumptions, limitations and actuarial relevance of the modelling approaches.

##  Research Questions
1. What are the distributional characteristics of claim frequency and aggregate claim costs?
2. Which policyholder characteristics are associated with claim frequency and aggregate claim costs?
3. How well does Negative Binomial regression model claim frequency after accounting for exposure?
4. How effectively can a two-part Tweedie GAM model aggregate claim costs?

## Research Objectives
1. Explore the distributions of claim counts and aggregate claim costs.
2. Investigate the relationships between policyholder characteristics and claims experience.
3. Develop and assess a Negative Binomial regression model for claim frequency, incorporating exposure as an offset.
4. Develop and evaluate a two-part logistic–Gamma model for aggregate claim costs.
5. Assess model adequacy and predictive performance using diagnostic tests and cross-validation.
## Dataset Description and Data Source

The project uses the **Health Insurance Actuarial Playground** dataset, a synthetic South African health insurance portfolio created by Sbusiso Mdingi and made available on Kaggle.

The dataset contains 100,000 policy-level observations and 11 columns. Each observation represents a principal policyholder and includes the following variables:

| Variable | Description |
|---|---|
| Policy_ID | Unique policy identifier |
| Age | Policyholder's age |
| Sex | Policyholder's sex |
| BMI | Body Mass Index |
| Smoker | Smoking status |
| Province | South African province |
| Plan | Insurance benefit plan |
| Children | Number of dependent children |
| Exposure | Policy exposure |
| ClaimCount | Number of claims |
| Charges | Total aggregate claim costs per policy, in South African rand |

The dataset is synthetic and does not contain actual records from an insurance company. It is intended for learning, statistical modelling and testing insurance pricing techniques.

**Data source:** [Health Insurance Actuarial Playground – Kaggle](https://www.kaggle.com/datasets/sbusisomdingiyaesbu/health-insurance-actuarial-playground)

**Additional documentation:** [healthsim R package documentation](https://cran.r-project.org/web/packages/healthsim/refman/healthsim.html), which describes the data-generating process and the variables used in the portfolio simulation.

## Data Quality Assessment

The dataset contains 100,000 observations and 11 variables. Initial inspection was performed in R to assess its structure, completeness and consistency.

The dataset contains no missing values across the 11 variables. No duplicate observations or repeated policy identifiers were found.

The variables were imported with five character columns (`Policy_ID`, `Sex`, `Smoker`, `Province` and `Plan`) and six numeric columns. This structure is consistent with the distinction between policy identifiers, categorical characteristics and numerical measurements.

A summary of the numerical variables showed:

- **Age:** ranges from 18 to 85 years, with a mean of 45.94.
- **BMI:** ranges from 16 to 50, with a mean of 27.69.
- **Children:** ranges from 0 to 5, with a mean of 0.81.
- **Exposure:** ranges from 0.1 to 1, with a mean of 0.91.
- **ClaimCount:** ranges from 0 to 62, with a mean of 2.
- **Charges:** ranges from 0 to R4,767,042, with a mean of R42,005.

These initial checks indicate that the dataset is complete, with unique policy identifiers and no duplicated records. However, completeness does not necessarily imply that all observations are free from unusual or extreme values. The distributions and relationships between variables are investigated further during exploratory data analysis.

## Preliminary Identification of Extreme Observations

During the initial data investigation, two policies were flagged for having unusually large values in `Charges` and `ClaimCount`.

- **Policy P0059437:** A 44-year-old male smoker from the Western Cape, enrolled in the Standard plan, with a BMI of 27.2 and two children. The policy recorded 5 claims and approximately R4,767,042 in aggregate charges.
- **Policy P0094906:** An 85-year-old female non-smoker from Gauteng, enrolled in the Comprehensive plan, with a BMI of 30.1 and no children. The policy recorded 62 claims and approximately R998,573 in aggregate charges.

These observations were flagged because their values were unusually high relative to the overall dataset. They were retained for analysis because their unusual values alone do not establish that they are erroneous. Their potential influence on the statistical analysis and model estimates was considered during subsequent modelling.

## Exploratory Data Analysis

### Claim Frequency Distribution
<img width="1320" height="679" alt="image" src="https://github.com/user-attachments/assets/fb2f031d-2f1b-4bd8-8f42-0beaa9a753e3" />
The histogram shows that claim counts are concentrated at relatively low values, with most policies recording only a small number of claims. The distribution is positively skewed (right-skewed), with a long upper tail extending towards higher claim counts.

The boxplot further highlights the presence of unusually high claim counts. These extreme observations lie considerably above the central distribution and indicate substantial variation in the number of claims recorded across policies.

Together, these plots suggest that claim frequency is not symmetrically distributed. The concentration of observations at lower counts, combined with the presence of high claim counts, provides an initial indication that a model capable of accommodating overdispersion may be appropriate.

### Aggregate Claim Charges Distribution
<img width="1335" height="683" alt="image" src="https://github.com/user-attachments/assets/b59736fb-74b8-4bc6-8973-a0ffd21bdd62" />
The histogram of aggregate claim charges also shows a strongly right-skewed distribution. Most policies have relatively low aggregate charges, while a small number of policies have substantially higher costs, producing a long upper tail.

An important feature of this distribution is the presence of zero charges. Approximately 37.38% of policies have zero aggregate charges, meaning that no positive claim costs were recorded for these policies during the observed exposure period.

The boxplot reinforces the presence of extreme observations, with several policies recording charges substantially higher than the majority of the portfolio. These observations contribute to the long upper tail and indicate considerable variability in aggregate claim costs.

The large proportion of zero charges and the strong right skewness are important considerations when selecting an appropriate modelling framework for aggregate claim costs.

## Modelling Approach

The distribution of claim counts suggests the need for a model that can accommodate overdispersion. Therefore, a **Negative Binomial regression model** will be investigated to model claim frequency, incorporating policy exposure through an offset.

For aggregate claim costs, the substantial proportion of zero observations and the strong right skewness motivate the investigation of a **two-part Tweedie Generalized Additive Model (GAM)**. This framework will be assessed for its ability to account for the occurrence of positive claims and the variation in aggregate costs.

## Mathematical Framework

### 1. Claim Frequency: Negative Binomial Regression

Let $Y_i$ represent the number of claims for policy $i$, and $E_i$ its exposure.

The claim count is assumed to follow a Negative Binomial distribution:

$$
Y_i \sim NB(\mu_i, \theta)
$$

The expected claim count is modelled using a log link with an exposure offset:

$$
\log(\mu_i) = \log(E_i) + \eta_i
$$

where:

$$
\eta_i = \beta_0 + \sum_{j=1}^{p} \beta_j X_{ij}
$$

The conditional variance is:

$$
\text{Var}(Y_i) = \mu_i + \frac{\mu_i^2}{\theta}
$$

This allows the model to accommodate overdispersion, where the variance exceeds the mean.

### 2. Aggregate Claim Costs: Two-Part Modelling Framework

A two-part modelling framework is investigated to account for zero aggregate charges and the distribution of positive costs.

**Part 1: Probability of Positive Charges**

A logistic regression model estimates the probability of a policy recording positive aggregate charges:

$$
P(C_i > 0) = p_i
$$

$$
\log\left(\frac{p_i}{1 - p_i}\right) = \alpha_0 + \sum_{j=1}^{p} \alpha_j X_{ij}
$$

**Part 2: Positive Aggregate Costs**

A suitable positive-cost model is fitted using policies with positive charges only:

$$
E(C_i \mid C_i > 0) = m_i
$$

The model is selected based on distributional suitability, diagnostic results and predictive performance.

**Combined Expected Aggregate Costs**

The expected aggregate cost per policy is obtained by combining both components:

$$
E(C_i) = p_i m_i
$$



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
### Boxplot Analysis and Motivation for Two-Part Modelling
<img width="984" height="552" alt="image" src="https://github.com/user-attachments/assets/f4a0e39d-6fee-4200-80b5-9fe75e550f71" />

**What we did**

A boxplot was used to examine the distribution of policyholder charges and identify observations that were unusually large relative to the central distribution. The plot provided a visual summary of the median, interquartile range, upper whisker and potential extreme observations.

**What we learned**

The boxplot highlighted the substantial right-skewness of the Charges variable. Most observations were concentrated within a comparatively lower range, while a smaller number of policyholders had considerably higher charges.

These observations were consistent with our earlier exploratory analysis and influential-observation investigation. In particular, the Gamma regression analysis identified a small number of high-charge observations with relatively large Cook's distances and positive deviance residuals, indicating that the model substantially underpredicted their charges.

Importantly, observations beyond the boxplot whiskers are not necessarily data errors. They may represent genuine high-cost policyholders and should not be removed without supporting evidence.

**Motivation for Two-Part Modelling**

Further examination of the Charges variable revealed that approximately 37.38% of policyholders had zero charges, while the remaining 62.62% had positive charges.

This presented an additional modelling challenge because the Gamma distribution is defined for strictly positive response values and cannot directly accommodate zero observations.

Rather than excluding all zero-charge observations and relying exclusively on a model for positive charges, we decided to consider a two-part modelling approach.

The approach separates the modelling problem into two components:

1. **Probability of positive charges:** A logistic regression model is used to estimate the probability that a policyholder has positive charges, based on their characteristics.
2. **Amount of positive charges:** A Gamma GLM with a log link is used to model the expected amount of charges, conditional on charges being positive.

Combining these two components allows us to estimate expected charges across the entire policyholder population while accounting for both zero and positive observations.

This approach also recognises that the factors associated with whether a policyholder incurs positive charges may differ from those associated with the amount of charges incurred.

#### Probability of positive charges diagnostics
<img width="969" height="561" alt="image" src="https://github.com/user-attachments/assets/31da3b8c-2509-4eea-9bd3-7b7961a5ae96" />
The logistic regression model was evaluated using simulation-based residual diagnostics with 500 simulations in DHARMa. The uniformity, dispersion and outlier tests returned p-values above 0.05, indicating no statistically significant evidence of non-uniformity, overdispersion or an excess of outliers. These results suggest that the model provides an acceptable fit in terms of the diagnostic properties examined, although further evaluation of predictive performance and calibration is still necessary.

#### Probability of Amount of positive charges
<img width="990" height="550" alt="image" src="https://github.com/user-attachments/assets/f6400a3a-2fa8-4ed5-b695-7379d07e0fd7" />

The DHARMa diagnostic plots show some deviations from the expected residual behaviour, although these departures are not particularly pronounced. The QQ plot displays relatively small deviations around the middle of the distribution, while the residual-versus-predicted plot exhibits a noticeable mountain-shaped pattern, with deviations of approximately 0.125. This suggests that some systematic structure remains unexplained by the Gamma model. Although the model captures certain aspects of the positive-charge distribution, its diagnostic results indicate that further improvements may be necessary.

<img width="989" height="565" alt="image" src="https://github.com/user-attachments/assets/2976a4f3-7724-4e6f-b9c1-487eb78cee4b" />

**Further Research**

Although the two-part approach addresses the presence of zero observations, the substantial right-skewness and exceptionally large charges remain important considerations.

The upper tail of the Charges distribution may require further investigation using specialised extreme value distributions, such as the Generalised Pareto Distribution (GPD).

However, a detailed extreme value analysis is reserved for future research. The current project focuses on developing and evaluating the two components of the charge-modelling framework.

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
