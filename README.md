# insurance-claims-analysis

# Insurance Claims Analysis and Risk Modelling

**Statistical modelling of claim frequency and aggregate insurance costs using R.**

## Project Overview

This project investigates a synthetic South African health insurance portfolio using exploratory data analysis and statistical modelling techniques in R.

The study focuses on two key aspects of insurance claims experience: **claim frequency** and **aggregate claim costs**. The analysis begins by examining the distribution of claim counts and insurance charges, assessing the extent of zero claims, skewness and extreme observations, and exploring how policyholder characteristics relate to claims experience.

For claim frequency, a Negative Binomial regression model is developed to account for overdispersion in the claim count data. Policy exposure is incorporated through an offset term to account for differences in the period each policy is exposed to the risk of generating claims.

For aggregate claim costs, a two-part modelling framework is investigated to account for the substantial proportion of policies with zero charges. The first component uses logistic regression to estimate the probability of a policy generating positive aggregate claims, while the second uses a Tweedie GAM (Generalized Additive Model) to estimate expected aggregate charges conditional on positive charges. The two components are combined to obtain the unconditional expected aggregate charges at policy level.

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
4. Develop and evaluate a two-part Tweedie GAM for aggregate claim costs.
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

## Tools and Technologies

The project was developed using the following tools and technologies:

- **Programming Language:** R – used for data preparation, exploratory analysis, statistical modelling, diagnostics and predictive validation.
- **Development Environment:** RStudio – used for writing and executing R scripts.
- **Data Import:** `readr` – used to import the insurance dataset.
- **Statistical Modelling:** `MASS` for Negative Binomial regression and `mgcv` for Generalized Additive Models (GAMs).
- **Model Diagnostics and Visualisation:** `DHARMa` for simulation-based residual diagnostics and `mgcViz` for visualising and examining GAM model fits.
- **Data Manipulation:** `dplyr` and `tidyr` – used for data transformation and organisation.
- **Data Visualisation:** `ggplot2` and `patchwork` – used to create and combine statistical visualisations.
- **Interactive Visualisation:** Tableau Public – used to develop an interactive dashboard for communicating portfolio insights.
- **Version Control and Project Hosting:** Git and GitHub – used for version control and project sharing.
  
## Data Quality Assessment

The dataset contains 100,000 observations and 11 variables. Initial inspection was performed in R to assess its structure, completeness and consistency.

The dataset contains no missing values across the 11 variables. No duplicate observations or repeated policy identifiers were found.

The variables were imported with five character columns (Policy_ID, Sex, Smoker, Province and Plan) and six numeric columns. This structure is consistent with the distinction between policy identifiers, categorical characteristics and numerical measurements.

**Descriptive Statistics**

The numerical descriptive statistics indicate that policyholders have a mean age of 45.94 years and a mean BMI of 27.69. ClaimCount has a mean of 2 and a median of 1, suggesting that the average may be influenced by policies with relatively high claim counts. Similarly, Charges has a mean of R42,005 compared with a median of R11,470, indicating substantial variation and a potentially right-skewed distribution. Exposure has a mean of 0.91, with most policyholders having an exposure of 1.

The categorical distributions show that females account for 52.04% of policyholders, while smokers represent 21.52%. Gauteng has the largest geographical representation at 37.89%. Standard is the most common insurance plan, accounting for 47.72% of policyholders.

The numerical variables also showed the following ranges:

Age: 18 to 85 years.

BMI: 16 to 50.

Children: 0 to 5.

Exposure: 0.1 to 1.

ClaimCount: 0 to 62.

Charges: R0 to R4,767,042.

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

## Interactive Tableau Dashboard

https://public.tableau.com/app/profile/rabolai.motinyane/viz/InsuranceAnalysis_17968282441020/Dashboard1

<img width="1329" height="586" alt="image" src="https://github.com/user-attachments/assets/fa9c4993-2d7c-4d79-b7e0-cb31667e84d4" />

To complement the statistical analysis, I developed an interactive dashboard using Tableau to communicate key findings from the insurance claims dataset.

The dashboard provides an overview of the insurance portfolio through:

- **Key Performance Indicators (KPIs):** Total exposure, aggregate charges, claim frequency and pure premium.
- **Geographical Risk Analysis:** A map showing the distribution of insurance exposure across provinces.
- **Risk Matrix:** A comparison of claim frequency and claim severity across insurance plans.
- **Demographic Analysis:** Comparison of pure premiums across age groups and sex.
- **Plan Risk Analysis:** Comparison of insurance plans based on pure premium.

The dashboard demonstrates how statistical analysis can be translated into visual insights to support insurance risk assessment and decision-making.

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

A Tweedie Generalized Additive Model (GAM) is fitted to policies with positive aggregate charges to estimate expected costs.

The conditional mean is specified using a log link:

$$
\log(m_i) = \beta_0 + \sum_{j=1}^{p} f_j(X_{ij})
$$

where $m_i = E(C_i \mid C_i > 0)$, and $f_j(\cdot)$ represents smooth functions that allow nonlinear relationships between explanatory variables and aggregate costs.

The Tweedie variance function is:

$$
\mathrm{Var}(C_i \mid C_i > 0) = \phi m_i^q
$$

where $\phi$ is the dispersion parameter and $q$ is the Tweedie power parameter.

**Combined Expected Aggregate Costs**

The expected aggregate cost per policy is obtained by combining the probability of positive charges and the expected cost conditional on positive charges:

$$
E(C_i) = p_i m_i
$$

## Model Development

### Negative Binomial 

**Model Results**

The Negative Binomial regression model was fitted using 100,000 policy observations, incorporating exposure as an offset.

The estimated dispersion parameter was 3.1993, allowing the model to account for overdispersion in claim frequency.

The results indicate positive associations between claim frequency and age, BMI, smoking status and number of children. Male policyholders had lower estimated claim frequency than female policyholders, holding other variables constant.

Differences in claim frequency were also observed across provinces and insurance plans. However, not all provincial effects were statistically significant at the 5% level.

These results describe associations between policyholder characteristics and claim frequency within the simulated insurance portfolio.

**Diagnostics**

<img width="1336" height="667" alt="image" src="https://github.com/user-attachments/assets/51bbef6f-4640-4b05-be0c-53efbae18524" />
The Negative Binomial model was assessed using simulation-based residual diagnostics in DHARMa.

The quantile residual plot shows that the observed residuals closely follow the expected 45-degree reference line, suggesting that the model captures the overall distribution of claim counts reasonably well. The residual distribution also appears approximately uniform, with no obvious systematic deviations.

Overall, the diagnostic plots suggest that the Negative Binomial model provides a reasonable fit to the claim frequency data.

**Five-fold cross-validation**

<img width="552" height="348" alt="image" src="https://github.com/user-attachments/assets/e196ff00-0b35-4566-90e5-d73953e0cba9" />

Five-fold cross-validation was performed to evaluate the predictive performance and consistency of the Negative Binomial model.

The model achieved an average RMSE of 2.16 and an average MAE of 1.34 across the five folds. The MAE remained almost identical across all folds, while RMSE showed a slightly higher value in the first fold before remaining relatively stable in the subsequent folds.

The average bias was -0.0055, indicating that the model had very little systematic prediction error. Overall, the results suggest consistent predictive performance across the five validation folds.

**Actual vs Predicted Claim Counts**

<img width="557" height="346" alt="image" src="https://github.com/user-attachments/assets/548f5aaf-0a92-4086-ad59-9552ed2633a7" />

The actual versus predicted plot illustrates the relationship between observed claim counts and the values estimated by the Negative Binomial model.

Most observations are concentrated at relatively low claim counts. However, the model produces less extreme predictions for policies with particularly high observed claim frequencies. This is reflected by observations falling below the 45-degree reference line at higher claim counts, suggesting some underprediction of extreme claim frequencies.

This indicates that while the model captures the general claim frequency patterns, its predictions are less accurate for policies with unusually high claim counts.
### Probability of positive charges(logistic regression)

**Model Results**
A logistic regression model was fitted to estimate the probability of a policy recording positive aggregate charges. The response variable was defined as a binary indicator, distinguishing policies with positive charges from those with zero charges.

The results indicate positive associations between the probability of positive charges and age, BMI, smoking status and number of children. Male policyholders had lower estimated odds of recording positive charges than female policyholders, holding other variables constant.

Differences were also observed across geographical regions and insurance plans. However, not all provincial effects were statistically significant at the 5% level.

The model provides the first component of the two-part framework by estimating the probability of positive aggregate charges for each policy.

**Diagnostics**

<img width="1304" height="594" alt="image" src="https://github.com/user-attachments/assets/4140ac3e-7d26-49b4-9464-22abe80d7d94" />

The logistic regression model was assessed using simulation-based residual diagnostics in DHARMa. The quantile residual plot shows that the observed residuals closely follow the expected 45-degree reference line. The residuals also appear approximately uniformly distributed, suggesting no substantial departure from the expected residual distribution.

Overall, the diagnostic results indicate that the logistic regression model provides a reasonable fit to the data.

### Tweedie Generalized Additive Model: Positive Aggregate Charges

**Model Results**

A Tweedie Generalized Additive Model (GAM) was fitted to the 62,622 policies with positive aggregate charges. The model uses a log link and incorporates smooth terms for Age, BMI and ClaimCount to allow for potentially nonlinear relationships with aggregate charges. The remaining explanatory variables were included as parametric terms.

The model explained approximately 38.8% of the deviance, with an adjusted R-squared of 0.354.

All three smooth terms were statistically significant:

Age: The estimated relationship suggests a nonlinear association between age and positive aggregate charges.

BMI: The results indicate a nonlinear relationship between BMI and positive aggregate charges.

ClaimCount: Claim count showed a particularly strong nonlinear association with positive aggregate charges.

Among the parametric terms, smoking status, insurance plan, sex and several provincial categories showed statistically significant associations with positive aggregate charges. The number of children was also statistically significant, with a negative estimated coefficient.

The estimated Tweedie power parameter was 1.99, indicating that the fitted variance structure is close to that of a Gamma distribution.

These results describe the relationships captured by the fitted model. Its adequacy is assessed separately using residual diagnostics.

**Diagnostics**

<img width="1281" height="563" alt="image" src="https://github.com/user-attachments/assets/36fb0bc6-c78c-4206-bbba-167afe56f48f" />

The Tweedie GAM was assessed using simulation-based residual diagnostics in DHARMa.

The QQ plot shows noticeable deviations from the expected 45-degree reference line. This is supported by the uniformity test, which indicates a significant departure from the expected uniform residual distribution (p < 0.001).

The dispersion test also identified significant underdispersion (dispersion = 0.917, p = 0.008), suggesting that the observed residual variability was lower than expected under the fitted model.

The residual-versus-predicted plot further reveals systematic patterns, indicating that the model does not adequately capture the distribution of positive aggregate charges.

Overall, the diagnostic results suggest that the Tweedie GAM does not provide an adequate fit to the positive aggregate cost data.

### Combined model 

<img width="1297" height="534" alt="image" src="https://github.com/user-attachments/assets/167b7755-e6b3-443b-9bdf-08664461ec68" />

The predictive performance of the two-part model was evaluated using five-fold cross-validation. In each iteration, 80% of the observations were used for model training, while the remaining 20% were used for validation. This process was repeated five times, with each observation appearing in the validation set once.

The first four folds produced relatively consistent results, with RMSE values ranging from approximately R55,164 to R72,029 and MAE values ranging from approximately R26,650 to R27,206. However, the fifth fold recorded a substantially higher RMSE of approximately R22.84 million and an MAE of approximately R188,577.

The unusually large errors in the fifth fold were primarily associated with extreme prediction errors for high-cost policies. In particular, the model substantially overpredicted the aggregate charges of one policy, producing an estimated cost of approximately R3.23 billion against actual charges of approximately R998,573.

These results indicate that although the model produced relatively consistent predictions across the first four folds, its performance was unstable when predicting certain extreme observations. Consequently, the overall cross-validation performance was heavily affected by the fifth fold.

<img width="1305" height="529" alt="image" src="https://github.com/user-attachments/assets/63947875-861d-4e77-9a6a-3178c18d6c70" />

The smooth term for ClaimCount shows a nonlinear relationship with positive aggregate charges. However, the estimated effect increases sharply towards the upper end of the claim count range. This behaviour occurs in a region with relatively few observations, resulting in greater uncertainty in the estimated smooth function.

The sharp increase has important implications for predictions from the model. Since a log link is used, large positive effects on the linear predictor scale translate into substantial increases in predicted aggregate charges. This was evident during cross-validation, where the model generated an extremely large prediction for a policy with 62 claims.

This suggests that the model is unstable in the upper tail of the claim count distribution and has difficulty producing reliable predictions for policies with unusually high claim frequencies.

## Key Findings

The analysis identified several important patterns in the synthetic health insurance portfolio.

### Claim Frequency

The Negative Binomial regression model provided a suitable approach for modelling claim frequency while accounting for overdispersion. The results showed positive associations between claim frequency and age, BMI, smoking status and number of children. The model also identified differences in claim frequency across insurance plans and geographical regions.

Simulation-based residual diagnostics suggested a reasonable overall fit. Five-fold cross-validation produced relatively consistent predictive errors, with an average RMSE of approximately 2.16 claims and an MAE of approximately 1.34 claims.

### Probability of Positive Aggregate Charges

The logistic regression model identified several policyholder characteristics associated with the probability of recording positive aggregate charges. Age, BMI, smoking status and number of children were positively associated with the odds of positive charges, while male policyholders had lower estimated odds than female policyholders, holding other variables constant.

The diagnostic assessment suggested that the logistic component provided a reasonable fit to the binary response.

### Positive Aggregate Costs

The Tweedie GAM identified nonlinear relationships between positive aggregate charges and age, BMI and claim count. However, simulation-based diagnostics revealed departures from the expected residual distribution, indicating limitations in the model's ability to capture the positive-cost data.

Five-fold cross-validation further exposed instability in the upper tail, particularly in the fifth fold, where an extremely large prediction substantially increased the prediction errors.

Overall, the analysis demonstrates the importance of considering distributional characteristics, model diagnostics and out-of-sample predictive performance when developing insurance claims models.

## Research Questions: Summary of Findings

The findings of the analysis are evaluated against the research questions established at the beginning of the project.

**1. What are the distributional characteristics of claim frequency and aggregate claim costs?**

**Answered.** Exploratory data analysis identified positively skewed claim counts and strongly right-skewed aggregate charges. The analysis also identified a substantial proportion of policies with zero aggregate charges and unusually high observations in both distributions.

**2. Which policyholder characteristics are associated with claim frequency and aggregate claim costs?**

**Partially answered.** The Negative Binomial and logistic regression models identified several characteristics associated with claim frequency and the probability of positive aggregate charges. The Tweedie GAM also identified nonlinear relationships between policyholder characteristics and positive aggregate costs. However, limitations in the positive-cost model mean that these relationships should be interpreted cautiously.

**3. How well does Negative Binomial regression model claim frequency after accounting for exposure?**

**Answered.** The Negative Binomial model accommodated overdispersion and showed reasonable residual diagnostics. Five-fold cross-validation produced relatively consistent predictive performance, with an average RMSE of approximately 2.16 claims and an MAE of approximately 1.34 claims.

**4. How effectively can a two-part modelling framework estimate aggregate claim costs?**

**Partially answered.** The two-part framework was implemented by combining a logistic regression model for the probability of positive charges with a Tweedie GAM for positive aggregate costs. However, diagnostic departures in the Tweedie GAM and unstable predictions in the fifth validation fold indicate that the framework requires further refinement before its predictive reliability can be established.

Overall, the research questions were addressed to varying degrees. The analysis produced a reasonably supported claim frequency model, while the aggregate cost modelling highlighted challenges that require further investigation.

## Limitations and Further Work

This project has several limitations that should be considered when interpreting the findings:

- **Synthetic data:** The dataset may not fully represent the complexity of real-world insurance claims experience.
- **Exposure assumption:** Exposure was assumed to represent the proportion of the observation period during which a policy was at risk. Its exact meaning in the dataset could not be independently established.
- **Extreme observations:** Unusually high claim counts and aggregate charges presented challenges for model estimation and prediction.
- **Positive-cost model:** The Tweedie GAM showed departures from the expected residual distribution and unstable predictions for certain high-cost policies.
- **Predictive performance:** The two-part model produced inconsistent results across the five validation folds, indicating that further refinement is needed.

### Further Work

Future work could investigate alternative severity distributions, improved treatment of extreme claims, alternative smooth specifications and additional predictive modelling approaches. Validation using real insurance portfolio data would also help assess the practical applicability of the findings.
## References

1. Chen, T., Desmond, A. F., & Adamic, P. (2023). Generalized additive modelling of dependent frequency and severity distributions for aggregate claims. *Journal of Statistical and Econometric Methods, 12*(4).

2. Duan, N., Manning, W. G., Morris, C. N., & Newhouse, J. P. (1983). A comparison of alternative models for the demand for medical care. *Journal of Business & Economic Statistics, 1*(2), 115–126.

3. Hilbe, J. M. (2011). *Negative binomial regression* (2nd ed.). Cambridge University Press. https://doi.org/10.1017/CBO9780511973420

4. Kurz, C. F. (2017). Tweedie distributions for fitting semicontinuous health care utilization cost data. *BMC Medical Research Methodology, 17*, Article 171. https://doi.org/10.1186/s12874-017-0445-y

5. Smyth, G. K., & Jørgensen, B. (2002). Fitting Tweedie's compound Poisson model to insurance claims data: Dispersion modelling. *ASTIN Bulletin, 32*(1), 143–157. https://doi.org/10.2143/AST.32.1.1020

6. Wood, S. N. (2017). *Generalized additive models: An introduction with R* (2nd ed.). Chapman and Hall/CRC. https://doi.org/10.1201/9781315370279

## Acknowledgement of AI-Assisted Tools

ChatGPT and Google Gemini were used as learning and support tools during the development of this project. They assisted with understanding statistical concepts, exploring modelling approaches, troubleshooting R code and clarifying technical questions.

The data analysis, evaluation of model outputs, interpretation of statistical results and conclusions presented in this project were carried out by me. I reviewed and assessed the suggestions provided by these tools and took responsibility for the analytical decisions and final findings.

These tools were used to support my learning and problem-solving process, rather than replace my understanding of the statistical methods applied.
