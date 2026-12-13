# zepto-sql-inventory-analysis
# Zepto Inventory Analysis Using SQL

## Project Overview

This project explores an e-commerce inventory dataset to demonstrate how SQL supports retail inventory analysis and business decision-making. It covers database setup, exploratory data analysis (EDA), data cleaning, and business-focused queries to understand product pricing, discounts, stock availability, and estimated inventory revenue.

## Project Objectives

- Explore product categories, prices, and inventory availability.
- Identify missing, invalid, and duplicate records.
- Standardize prices by converting paise to Indian rupees.
- Analyze discounts and identify value-for-money products.
- Estimate potential revenue by category using inventory quantities and selling prices.
- Identify out-of-stock, high-value products and inventory patterns.

## Dataset

**Source:** [Zepto Inventory Dataset on Kaggle](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset/data?select=zepto_v2.csv)  
**Dataset file:** `zepto_v2.csv`

### Key Columns

| Column | Description |
| --- | --- |
| `name` | Product name displayed in the app |
| `category` | Product category, such as fruits, snacks, or beverages |
| `mrp` | Maximum retail price; originally recorded in paise |
| `discountPercent` | Discount percentage applied to MRP |
| `discountedSellingPrice` | Final selling price; originally recorded in paise |
| `availableQuantity` | Units available in inventory |
| `weightInGms` | Product weight in grams |
| `outOfStock` | Boolean stock-availability indicator |
| `quantity` | Quantity per package; may have mixed interpretations for loose produce |

## Tools and Skills

- **SQL:** Database and table creation, filtering, aggregation, grouping, sorting, and business analysis
- **Exploratory Data Analysis (EDA):** Data profiling and identifying inventory patterns
- **Data Cleaning:** Null checks, invalid-price removal, and price standardization
- **Retail Analytics:** Discount analysis, stock monitoring, and estimated revenue analysis

## Project Workflow

### 1. Database and Table Creation

Created a SQL database and table to organize the inventory dataset.

### 2. Data Import

Imported the inventory dataset from a local CSV file into the database.

### 3. Exploratory Data Analysis

- Counted total records.
- Previewed sample records and inspected the dataset structure.
- Checked for null values.
- Identified distinct product categories.
- Compared in-stock and out-of-stock products.
- Checked for repeated product records.

### 4. Data Cleaning

- Removed records with zero MRP or zero discounted selling price.
- Converted `mrp` and `discountedSellingPrice` from paise to rupees for consistent analysis.

### 5. Business Analysis

Answered the following questions using SQL:

1. Which 10 products offer the highest discount percentages?
2. Which high-MRP products are currently out of stock?
3. Which product categories have the highest estimated potential revenue?
4. Which products have an MRP above ₹500 but offer minimal discounts?
5. Which five categories offer the highest average discounts?
6. Which products offer the best price per gram?
7. How can products be classified into low-, medium-, and bulk-weight groups?
8. What is the total inventory weight in each product category?

## Key Business Insights

- **Highest product discounts:** Dukes wafers products offered a reported **51% discount**, followed by Ceres Foods and Chef's Basket products at **50%**.
- **Estimated revenue leaders:** **Munchies** and **Cooking Essentials** were among the categories with the highest estimated potential revenue.
- **Category discounts:** **Fruits & Vegetables** and **Meats, Fish & Eggs** were identified among the categories with the highest average discounts.

> **Note:** Estimated potential revenue is an inventory-based estimate, not actual realized sales revenue. Findings reflect the analyzed dataset and may change with updated inventory data.

## Business Value

The analysis can help retail teams:

- Monitor product availability and identify stock gaps.
- Understand discount distribution across categories.
- Compare pricing and value for money.
- Prioritize categories based on estimated inventory value.
- Improve inventory reporting through consistent data-cleaning practices.

## How to Reproduce the Analysis

1. Download `zepto_v2.csv` from the Kaggle dataset link above.
2. Create a database and inventory table in your preferred SQL environment.
3. Import the CSV, ensuring the data types match the dataset.
4. Run exploratory queries to inspect data quality and inventory distribution.
5. Clean invalid prices and convert price fields from paise to rupees.
6. Run SQL queries for discount, availability, weight, and estimated revenue analysis.

> SQL scripts are not included in this README. Add your database setup, cleaning, and analysis scripts to the repository to make the project fully reproducible.

## Skills Demonstrated

`SQL` · `Data Cleaning` · `Exploratory Data Analysis` · `Inventory Analytics` · `Retail Analytics` · `Business Insights`

## Author

**Shivaraj S**  
SQL and Data Analytics Portfolio Project

## Data Attribution

Dataset: [Zepto Inventory Dataset on Kaggle](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset/data?select=zepto_v2.csv)

