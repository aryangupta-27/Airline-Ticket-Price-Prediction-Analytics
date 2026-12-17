# ✈️ Airline Price Prediction & Analytics

### Data Analysis | Machine Learning | Business Intelligence

An end-to-end analytics project focused on understanding historical airline ticket pricing patterns and developing machine-learning models to estimate ticket prices using flight-related characteristics.

---

## 📌 1. Project Overview

Airline ticket prices vary across airlines, routes, travel classes, flight timings, journey duration and booking periods. Analysing these variations can help identify important pricing patterns within historical flight data.

This project uses data analytics, SQL, Python, machine learning and Power BI to analyse historical airline ticket prices, identify relevant pricing factors and develop predictive models.

**Project Focus:** Historical Airline Ticket Price Analysis and Prediction

## 🎯 2. Project Objectives

- Analyse historical airline ticket pricing patterns.
- Compare prices across airlines, routes and travel classes.
- Identify relationships between ticket prices and flight characteristics.
- Perform structured business analysis using SQL.
- Conduct Exploratory Data Analysis using Python.
- Develop and compare regression models.
- Present findings through interactive Power BI dashboards.

## 📂 3. Dataset Overview

- **Dataset:** Airline Ticket Price Prediction Dataset
- **Source:** Kaggle
- **Total Records:** 300,153
- **Target Variable:** Price
- **Problem Type:** Regression

### Key Features

| Feature | Description |
|---|---|
| Airline | Operating airline |
| Source City | Departure city |
| Destination City | Arrival city |
| Departure Time | Departure time category |
| Arrival Time | Arrival time category |
| Stops | Number of stops |
| Class | Travel class |
| Duration | Flight duration |
| Days Left | Days remaining before departure |
| Price | Historical ticket price |

*Dataset source URL: [Insert the original Kaggle dataset link here.]*

## 🛠️ 4. Tools & Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Data cleaning, PivotTables and analysis |
| PostgreSQL | SQL-based business analysis |
| Python | Data analysis and machine learning |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualisation |
| Scikit-learn | Model development and evaluation |
| Jupyter Notebook | Python development environment |
| Power BI | Interactive dashboards |

## 🔄 5. Project Workflow

1. Dataset Collection and Understanding
2. Data Cleaning and Preparation using Excel
3. Exploratory Business Analysis using Excel
4. SQL-Based Analysis using PostgreSQL
5. Exploratory Data Analysis using Python
6. Machine-Learning Model Development
7. Model Evaluation and Comparison
8. Power BI Dashboard Development

## 📊 6. Excel Analysis

Performed data preparation, exploratory business analysis and outlier analysis.

Key areas analysed:
- Airline and Travel Class Pricing
- Source and Destination Analysis
- Price by Number of Stops
- Departure Time Analysis
- Booking Lead-Time Analysis
- Outlier Detection using IQR

## 🗄️ 7. SQL Analysis

PostgreSQL was used to perform structured business analysis on the dataset.

Key analysis areas:
- Airline and Class Pricing Performance
- Route-Wise Average Price Analysis
- Price by Booking Lead Time
- Price by Number of Stops
- Overall Ticket Price Distribution
- Airline Ranking by Travel Class
- Route and Travel-Class Comparison

## 🐍 8. Python Exploratory Data Analysis

Python was used to explore the dataset and identify relationships between ticket prices and flight characteristics.

Key analysis areas:
- Univariate Analysis
- Bivariate Analysis
- Multivariate Analysis
- Price Distribution
- Airline and Class-Wise Pricing
- Route and Stop Analysis
- Correlation Analysis
- Feature Relationships

## 🤖 9. Machine Learning & Model Performance

Four regression approaches were developed and compared using a training and testing dataset.

### Model Comparison

| Model | MAE (₹) | RMSE (₹) | R² |
|---|---:|---:|---:|
| Baseline | 19,768.69 | 22,704.24 | ≈ 0.0000 |
| Linear Regression | 4,553.29 | 6,761.71 | 0.9113 |
| Decision Tree | 1,162.75 | 3,535.71 | 0.9757 |
| Decision Tree (Depth 20) | 1,416.27 | 3,441.69 | 0.9770 |
| Random Forest | 1,794.56 | 3,447.48 | 0.9769 |

### Key Findings

- Decision Tree and Random Forest performed substantially better than the baseline and Linear Regression.
- The original Decision Tree achieved the lowest MAE.
- The depth-20 Decision Tree achieved the lowest RMSE and highest R² among the compared models.
- Travel Class emerged as the strongest predictive signal in the Random Forest feature-importance analysis.
- Flight Duration and Days Left also contributed to the model predictions.

**Provisional Model Selection:** Decision Tree Regressor (max_depth = 20), based on its overall test-set results.

*Note: Model selection is provisional because the test set was also used during the comparison of tree depths. Cross-validation or a separate validation set is recommended for more rigorous evaluation.*

## 💡 10. Key Business Insights

- Travel Class is an important factor associated with historical ticket-price variation.
- Airline and route characteristics show differences in average ticket prices.
- Booking lead time and flight duration provide additional information for price estimation.
- Machine-learning models can identify complex relationships between flight attributes and historical ticket prices.
- Predicted prices can potentially support historical fare benchmarking and analytical review.

## ⚠️ 11. Project Scope & Limitations

This project focuses on historical ticket-price analysis and predictive estimation.

- Predictions are based on historical data and do not represent real-time airline fares.
- The project does not directly forecast actual passenger demand or booking volumes.
- Actual airline revenue, profitability or revenue improvement has not been measured.
- The dataset does not include live seat availability, booking records, competitor fares or airline operating costs.
- Model predictions are estimates, not guaranteed market prices.

## 📁 12. Repository Structure

```text
AIRLINE-PRICING-AND-DEMAND-ANALYTICS/
│
├── Dataset/
│   └── Clean_data.csv
│
├── Excel/
│   └── Excel_Analysis.xlsx
│
├── SQL/
│   └── SQL_Queries.sql
│
├── Python_EDA/
│   └── Python_Analysis(1).ipynb
│
├── Machine_Learning/
│   └── Machine_Learning.ipynb
│
├── PowerBI/
│   ├── PowerBI_Dashboard.pbix
│   └── Dashboard_Screenshots/
│       ├── Airline Pricing Analysis.png
│       ├── Route Analysis.png
│       └── Model Performance Analysis.png
│
├── Documentation/
│   └── Project_Document.pdf
│
└── README.md
```


## 📊 Power BI Dashboard

This section presents the interactive analysis and visual insights developed using Power BI.

### 1. Airline Pricing Analysis
![Airline Pricing Analysis](images/Airline%20Pricing%20Analysis.jpg)

### 2. Route Analysis
![Route Analysis](images/Route%20Analysis.jpg)

### 3. Model Performance Analysis
![Model Performance Analysis](images/Model%20Performance%20Analysis.jpg)


## 🚀 14. Future Scope

- Improve model validation using cross-validation.
- Explore additional predictive features.
- Evaluate model performance across airlines, routes and travel classes.
- Develop a user-friendly ticket-price estimation application.
- Incorporate additional operational and market data for broader analysis.

## 👨‍💻 15. Project Conclusion

This project demonstrates an end-to-end application of data analytics, SQL, Python, machine learning and business intelligence in the aviation sector.

By transforming historical flight data into structured analysis, predictive estimates and interactive dashboards, the project provides a practical understanding of airline ticket pricing patterns and data-driven decision-making.

---

**Project:** Airline Pricing & Demand Analytics  
**Domain:** Aviation | Business Analytics | Machine Learning  
**Focus:** Historical Price Analysis & Prediction
