# Retail Business Intelligence: SQL Server and Python
## Project overview

This project analyses 9,800 Superstore sales line items stored in Microsoft SQL Server. Python and Jupyter Notebook are used to validate the data, calculate sales metrics, and create business-focused visualizations.

The analysis examines sales performance over time, by category, region, customer segment, sub-category, and individual product.

**Tools:** SQL Server, SQL Server Management Studio (SSMS), Python, Jupyter Notebook, pandas, pyodbc, Matplotlib, and Seaborn.

## Data quality decisions

The dataset contains 9,800 sales line items. `Postal_Code` is the only field with missing values: 11 records, all from Burlington, Vermont.

These records represent USD 8,929.37 in sales, or 0.39% of total sales. They were retained because they are valid sales transactions and the missing postal codes do not affect category, region, customer segment, product, or time-based analysis.

Postal codes were not guessed or replaced. Any postal-code-level reporting should acknowledge that 11 records have missing values.

## Key findings

- Sales reached their highest level in 2018 at USD 722,052.
- Technology was the top category, generating USD 827,456.
- The West was the leading region at USD 710,220.
- Consumer was the largest customer segment, contributing USD 1,148,061.
- Phones and Chairs were the top sub-categories by sales.
- The Canon imageCLASS 2200 Advanced Copier was the highest-revenue product at USD 61,600.

## Visualizations

### Annual sales trend

![Annual sales trend](images/annual_sales_trend.png)

### Sales by region

![Sales by region](images/region_sales.png)

### Sales by category

![Sales by category](images/category_sales.png)

### Sales by customer segment

![Sales by customer segment](images/segment_sales.png)

### Top 10 sub-categories by sales

![Top 10 sub-categories by sales](images/top10_subcategory_sales.png)

### Top 10 products by sales

![Top 10 products by sales](images/top10_products_sales.png)

## SQL scripts

The `sql` folder contains the SQL Server queries used to calculate overall KPIs and analyse sales performance by category, region, customer segment, year, top products, and sub-category.
