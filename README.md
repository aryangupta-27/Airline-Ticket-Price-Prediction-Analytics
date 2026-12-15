# ✈️ Airline Ticket Price Prediction & Analytics

An end-to-end data analytics and machine learning project focused on understanding airline ticket pricing patterns, identifying key pricing factors, and predicting flight ticket prices using historical data.

## 📌 Project Overview

Airline ticket prices fluctuate based on several factors, including airline, travel class, route, number of stops, journey duration, and days left before departure.

This project uses data analytics and predictive modelling to explore these patterns and generate meaningful business insights.

## 🎯 Project Objectives

- Analyse airline ticket pricing patterns.
- Identify key factors influencing ticket prices.
- Perform exploratory data analysis.
- Develop and evaluate machine learning models.
- Build interactive dashboards for business insights.

## 📊 Dataset

- **Dataset:** Indian Airline Flight Price Dataset
- **Source:** Kaggle
- **Records:** 300,153
- **Original Features:** 12
- **Target Variable:** Price

## 🛠️ Tools & Technologies

| Technology | Application |
|---|---|
| Excel | Data cleaning, PivotTables & analysis |
| PostgreSQL | Data validation & SQL queries |
| Python | EDA & data visualisation |
| Scikit-learn | Predictive modelling |
| Power BI | Interactive dashboards |

## 🔍 Project Workflow

**1. Excel Analysis**
- Data cleaning and validation.
- Outlier detection using IQR.
- PivotTable analysis and visualisation.
- Airline, route, class and booking-window analysis.

**2. SQL Analysis – PostgreSQL**
- Dataset import and validation.
- Business-oriented SQL queries.
- Airline-wise and route-wise pricing analysis.
- Analysis of pricing patterns across different flight attributes.

**3. Exploratory Data Analysis – Python**
- Univariate, bivariate and multivariate analysis.
- Feature analysis and visualisation.
- Identification of pricing patterns and relationships.

**4. Machine Learning & Prediction**

Models developed and evaluated:
- Mean Baseline
- Linear Regression
- Decision Tree Regressor
- Random Forest Regressor

Model evaluation using MAE, RMSE and R².

**5. Power BI Dashboards**
- Airline Pricing Analysis.
- Route Analysis.
- Interactive filters and pricing visualisations.
- Airline, travel class and route comparisons.

## 📈 Model Performance

| Model | Test R² |
|---|---:|
| Linear Regression | 0.9113 |
| Decision Tree | 0.9757 |
| Tuned Decision Tree | **0.9770** |
| Random Forest | 0.9769 |

**Key Result:** The tuned Decision Tree achieved the highest test R² of 0.9770, while the original Decision Tree recorded the lowest test MAE of ₹1,162.75.

## 💡 Key Business Insights

- Travel class emerged as the most influential feature in the Random Forest model.
- Flight duration and days left also contributed to price predictions.
- Ticket prices vary across airlines and routes.
- Booking lead time and number of stops provide additional dimensions for pricing analysis.

## 📁 Repository Structure

```text
airline-ticket-price-prediction-analytics/
│
├── README.md
│
├── Dataset/
│
├── Excel_Analysis/
│
├── SQL_Analysis/
│
├── Python_Analysis/
│
├── Machine_Learning/
│
├── PowerBI_Dashboard/
│   └── Screenshots/


## 🚀 Business Application

The project demonstrates how data analytics and predictive modelling can support historical fare analysis, pricing comparisons, identification of pricing factors, and data-driven decision-making.

## 👨‍💻 Project Domain

**Business Analytics | Pricing Analytics | Predictive Modelling**

**Technology Stack:** Excel | PostgreSQL | Python | Machine Learning | Power BI
