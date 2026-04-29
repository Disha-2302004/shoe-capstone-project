# 👟 Shoe Brand Capstone Project

## 📊 Project Overview
This project is a complete end-to-end data science capstone covering:
- Web Scraping
- SQL Query Analysis
- Exploratory Data Analysis (EDA)
- Machine Learning Models

The dataset is built by scraping major shoe brands like Nike, Adidas, Puma, Skechers, Columbia, and Woodland.

---

## 🏗️ Project Structure

- **Web Scraping Notebook**
  - Extracted shoe details such as name, price, category, style code, colors, and product metadata from multiple brand websites.

- **SQL Analysis**
  - Created structured tables and performed analytical queries using joins, filtering, and aggregations.

- **EDA + Machine Learning**
  - Performed data cleaning, preprocessing, and visualization
  - Built regression models to predict:
    - 💰 Price of shoes
    - ⭐ Star Rating of products

---

## 🧰 Technologies Used

- Python
- Pandas, NumPy
- BeautifulSoup / Selenium (Web Scraping)
- SQL (MySQL / SQLite)
- Scikit-learn
- Matplotlib / Seaborn
- Jupyter Notebook

---

## 📂 Dataset Description

Three main tables were created:

### Table 1: Product Details
- ShoeName
- Category
- NoOfColors
- Price
- StyleCode

### Table 2: Product Variants
- CountOfSizes
- Color1 to Color5
- StyleCode

### Table 3: Reviews Data
- Reviews
- Size
- Comfort
- Durability
- StarRating
- StyleCode

---

## 📈 Machine Learning Models

### 1️. Price Prediction Model
- Model Used: Random Forest Regressor
- Features: Category, Comfort, Durability, NoOfColors, Size
- Evaluation Metrics:
  - MAE
  - MSE
  - R² Score

### 2️. Star Rating Prediction Model
- Model Used: Gradient Boosting Regressor
- Features: Comfort, Durability, Category, Size
- Evaluation Metrics:
  - MAE
  - R² Score

---

## 📊 Key Insights from EDA

- Category has moderate influence on shoe price
- Comfort and Durability are important factors for user ratings
- Most features show weak correlation with price, indicating complex pricing behavior
- Data required cleaning due to null values and inconsistent scraping outputs

---

## ⚠️ Challenges Faced

- Inconsistent web scraping data formats
- Missing values and noisy category labels
- Handling categorical encoding for ML models
- Preventing overfitting in regression models

---

## 🚀 Final Outcome

- Built a complete data pipeline from scraping to ML prediction
- Achieved strong predictive performance on structured dataset
- Learned real-world data handling and model optimization techniques



