# Credit Card Churn Analysis

An end-to-end data analytics project analyzing customer churn for a credit card company, combining SQL exploration, Python, and a dashboard for business stakeholders.

##  Business Problem
Customer attrition can negatively affect revenue and customer relationships. The project investigates behavioural and demographic factors associated with churn.
##  Project Overview
- Analyze historical customer data to identify churn drivers
- Build SQL queries for segmentation and retention metrics
- Perform exploratory data analysis (EDA) in Python
- Visualize KPIs in an interactive dashboard

##  Project Structure
- `data/` – Raw and processed datasets
- `notebooks/` – Jupyter notebooks for EDA and modeling
- `sql/` – SQL scripts for churn analysis
- `dashboard/` – Dashboard screenshots & assets
- `models/` – ML models for churn prediction

##  Tech Stack
Python • NumPy • Pandas  • SQL • PostgresSQL  • Power BI • Github  

##  Methodology
Data Collection
       ↓
Data Cleaning
       ↓
Exploratory Data Analysis
       ↓
SQL Analysis
       ↓
Power BI Visualization
       ↓
Machine Learning
       ↓
Business Recommendations

##  Key Findings
This analysis examined 10,127 credit card customers to understand customer attrition patterns and identify customer behaviours associated with churn.
# 1. Customer Attrition Rate

The dataset contained 10,127 customers, of whom 1,627 were classified as attrited customers and 8,500 as existing customers. This corresponds to an overall attrition rate of 16.07%, while 83.93% of customers remained active.

This finding indicates that customer attrition affected approximately one in six customers represented in the dataset, making customer retention an important area for further investigation.

# 2. Inactivity and Customer Attrition

Attrited customers had an average of 2.69 inactive months, compared with 2.27 months among existing customers. This represents a difference of approximately 0.42 months.

The difference suggests that greater inactivity is associated with customer attrition in this dataset. However, the analysis does not establish that inactivity directly causes customers to leave.

# 3. Transaction Activity and Customer Attrition

Attrited customers recorded an average of 44.93 transactions, compared with 68.67 transactions among existing customers.

This is a difference of approximately 23.74 transactions, meaning attrited customers had around 34.6% fewer transactions on average than existing customers.

Among the variables examined in this project, transaction count showed a notable difference between the two customer groups. Transaction activity could therefore be a useful indicator to investigate when identifying customers who may be at risk of attrition.

# 4. Attrition Across Income Categories

The highest observed attrition rate was among customers earning $120K or more, at 17.33%, followed closely by customers earning less than $40K, at 17.19%. Customers in the $60K–$80K income category had the lowest observed attrition rate, at 13.48%.

The difference between the highest and lowest rates was approximately 3.85 percentage points. This indicates that attrition occurred across all income categories and that income alone should not be treated as a sufficient indicator of customer churn.

# 5. Data Quality

The initial data-quality checks identified no missing values and no duplicate records among the 10,127 observations. After the cleaning step, the dataset retained 10,127 rows and 21 columns.

This provided a complete dataset for the descriptive analysis performed in this project. However, these checks do not independently establish that every field is accurate or free from other data-quality issues.

##  Recommendations
Based on the findings, the following actions could help a bank investigate and improve customer retention.

# 1. Monitor Declining Transaction Activity

Develop a monitoring process to identify customers whose transaction frequency has declined relative to their previous behaviour. The bank could then investigate whether these customers need additional engagement, product information or support.

The transaction-count difference observed in this analysis provides a reason to investigate this approach, but a separate evaluation would be needed to determine its effectiveness.

# 2. Introduce Early Inactivity Alerts

Monitor periods of customer inactivity and flag customers who remain inactive for extended periods. Customer-service teams could follow up with relevant communication to understand their needs and identify possible service issues.

The bank should test different inactivity thresholds before adopting them, rather than assuming that the average difference observed in this dataset defines an optimal threshold.

# 3. Design Retention Strategies for Different Customer Groups

Because attrition was observed across all income categories, retention strategies should consider customer behaviour and service needs alongside income. The bank should avoid relying on income alone to decide which customers receive retention support.

Further analysis could examine whether transaction frequency, inactivity and other account characteristics jointly help distinguish customers who leave from those who remain.

# 4. Evaluate Retention Initiatives Using Measurable Outcomes

Track the results of retention initiatives using indicators such as subsequent transaction activity, customer retention rate and campaign response rate. Where feasible, use controlled experiments to determine whether an intervention improves retention compared with existing practices.

This would help the bank assess the actual business value of its retention activities rather than relying on assumptions.

# 5. Extend the Analysis with Predictive Modelling

The current project uses descriptive analysis to compare attrited and existing customers. A useful next step would be to develop a classification model that estimates the likelihood of customer attrition.

Potential approaches include logistic regression and tree-based models. Their performance should be assessed on unseen data using metrics such as precision, recall, F1-score and a confusion matrix. The model should be compared against a suitable baseline before being considered useful for operational decisions.

## Conclusion
This project analysed 10,127 credit card customers to investigate customer attrition and its relationship with inactivity, transaction activity and income category.

The analysis found an overall attrition rate of 16.07%. Attrited customers had more inactive months on average and substantially fewer transactions than existing customers. Income-category differences were comparatively modest, with observed attrition rates ranging from 13.48% to 17.33%.

These findings suggest that customer engagement and transaction activity deserve further investigation as potential indicators of attrition. Banks could use these insights to guide customer monitoring, targeted retention initiatives and subsequent predictive analysis.

The project demonstrates how Python-based data cleaning, descriptive statistics and visualisation can help transform customer data into actionable business questions. Further statistical testing and predictive modelling would be needed to establish the strength of these relationships and evaluate how accurately customer attrition can be predicted.

## Limitations

1. The analysis is descriptive and does not establish causal relationships.
2. The differences reported are based on group averages and have not been tested for statistical significance in the current notebook.
3. The analysis does not include a trained and evaluated machine-learning model.
4. The results describe the available dataset and may not generalise to every bank or customer population.
5. The effectiveness of the recommended retention strategies would need to be tested using additional data and measurable outcomes.
