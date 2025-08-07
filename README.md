# Crop Yield Data Analysis & Modeling Project

This project explores, analyzes, and models crop yield data in India using an extensive agricultural dataset. It covers data cleaning, exploratory data analysis (EDA), feature engineering, visualization, and predictive modeling for both regression and classification tasks.

---

## 1. Dataset Overview

**Data Source:** Contains crop production records across multiple Indian states, years, and seasons.

**Key Columns:**
- `Crop`, `Crop_Year`, `Season`, `State`
- `Area (hectares)`, `Production (tonnes/kg)`, `Annual_Rainfall`, `Fertilizer`, `Pesticide`
- `Yield`: Calculated as `Production / Area` where not already present.

---

## 2. Data Cleaning & Preprocessing

- **Duplicates & Standardization:**
  - Removed duplicate rows.
  - Standardized text columns (`Crop`, `State`) using title case and stripped whitespace.

- **Missing Values Handling:**
  - Dropped rows missing critical data: `Crop`, `State`, `Production`, `Area`, `Crop_Year`.
  - Ensured `Area` and `Production` are strictly positive.

- **Feature Engineering:**
  - Created `Yield` feature: `Yield = Production / Area`.

- **Aggregates & Trends:**
  - Total production grouped by season, state, and year.
  - Year-over-year % change for production and yield.

- **Outlier Identification:**
  - Used the IQR method to detect outliers in `Yield` across states and seasons.

---

## 3. Exploratory Data Analysis (EDA) & Visualization

- **Descriptive Statistics:**
  - **Yield:** Mean ≈ 80; Median = 1.03; High variance due to outliers.
  - **Production:** Huge range – high in coconut/sugarcane, lower in grains/pulses.

- **Top Crops & Trends:**
  - High production crops: Coconut, Sugarcane, Rice.
  - Line plots show yield trends for major crops over time.

- **State & Seasonal Differences:**
  - Bar Charts: State-wise total production (e.g., Kerala for Coconut).
  - Boxplots: Yield distribution by season and top 5 crops.
  - Kharif season generally has higher average yield and production than Rabi.

- **Heatmaps & Scatter Plots:**
  - Heatmap: Avg yield matrix of `State × Crop` for top 10 crops.
  - Scatter: Area vs. Production, color-coded by Yield.

- **Variability Analysis:**
  - Standard deviation of yield by state.
  - Coefficient of Variation (CV) computed for crops and states.
  - Most stable crops (lowest CV): Khesari, Masoor, Rice.

- **Correlation Analysis:**
  - Yield vs. Production correlation per state.
  - Strongest correlation in Goa, Andhra Pradesh; weakest in others.

---

## 4. Predictive Modeling

### Regression (Yield Prediction)

- **Features:** All numeric + encoded `State`, `Crop`, `Season`.
- **Models Used:**
  - Linear Regression
  - Random Forest Regressor
  - Gradient Boosting Regressor
- **Performance:**
  - Random Forest Regressor performed best:  
    - RMSE ≈ 100  
    - R² ≈ 0.99

### Classification (Yield Category)

- **Categories:** Yield binned into Low, Medium, High.
- **Models Used:**
  - Decision Tree
  - Random Forest
  - Logistic Regression
- **Performance:**
  - Random Forest & Decision Tree: Perfect accuracy.
  - Logistic Regression: Slightly lower with minor misclassifications.
- **Evaluation:** Accuracy, Confusion Matrix, Precision, Recall, F1-score.

---

## 5. Key Insights

- **Major Crops:** Production is concentrated in a few key crops and states.
- **Seasonal Patterns:** Kharif > Rabi in average yield and production.
- **Consistency:** Some crops (Khesari, Rice) and states show low yield variability.
- **Outliers:** Coconut shows extremely high yields in specific states.
- **Trend Analysis:** Sugarcane shows fluctuating trends, worth deeper study.

---

## 6. How to Use This Project

- **Code Structure:**
  - Clean and preprocess data.
  - Perform EDA (stats + visualizations).
  - Feature engineering.
  - Regression and classification modeling.

- **Visualization Tools:**
  - Line plots, bar charts, boxplots, heatmaps, scatter plots.

- **Extension:**
  - Easily adaptable to other regions/crops or agricultural datasets.

---

## 7. Reproducibility

- **Libraries Used:**  
  `pandas`, `numpy`, `matplotlib`, `seaborn`, `sklearn`

- **File Used:**  
  `crop_yield.csv` (after cleaning)

- **Notebook:**  
  Well-commented and structured for clarity and reproducibility.

---

## 8. Conclusions

- Ensured high-quality data via cleaning, outlier handling, and standardization.
- Performed rich exploratory analysis uncovering valuable patterns.
- Built accurate models for both yield prediction and classification.
- Derived actionable insights for agriculture planning and policy decisions.

---

## 9. Illustrations

📌 *Recommended Screenshots to Add* :
- Line plots of yield trends over years.
- Bar charts of top producing states.
- Heatmaps of state × crop average yield.
- Coefficient of Variation (CV) bar plot.
- Scatter plot of Area vs. Production colored by Yield.

---

**🔁 This project provides a reusable, generalizable pipeline for agricultural analytics that can be applied to future datasets or extended to new research directions.**

