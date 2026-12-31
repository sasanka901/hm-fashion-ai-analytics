# AI-Powered Clothing Store Performance Analytics Dashboard

An end-to-end **Data Engineering, Data Warehousing, Machine Learning, and Business Intelligence** project built using Microsoft Fabric, dbt, Python, and Power BI.

The project transforms large-scale clothing retail data into actionable business insights through a modern data warehouse architecture and AI-powered analytical components. It combines historical sales analysis, customer segmentation, sales forecasting, and personalized product recommendations in an interactive Power BI dashboard.

---

## 1. Project Overview

Traditional business intelligence dashboards primarily display historical information through predefined charts, KPIs, and reports. However, modern retail businesses need more than descriptive analytics. They need intelligent systems that can identify customer behavior, anticipate future sales, and recommend relevant products.

This project aims to develop an AI-powered clothing store performance analytics solution that integrates data engineering, machine learning, and business intelligence.

The solution uses Microsoft Fabric to establish a centralized data platform, implements a Medallion Architecture for data processing, uses dbt for SQL-based transformations, and integrates trained machine learning models to generate predictive and recommendation-based insights.

### Main Objectives

- Build a scalable data engineering architecture using Microsoft Fabric.
- Implement Bronze, Silver, and Gold data processing layers.
- Develop a centralized data warehouse using a dimensional star schema.
- Implement data transformations and modeling using dbt.
- Develop machine learning models for customer segmentation, sales forecasting, and product recommendations.
- Integrate AI-generated outputs into Power BI.
- Develop an interactive dashboard that supports data-driven retail business decisions.

---

## 2. Technology Stack

| Category | Technologies |
|---|---|
| Cloud Data Platform | Microsoft Fabric |
| Data Storage | Microsoft Fabric Lakehouse |
| Data Warehouse | Microsoft Fabric Warehouse |
| Data Engineering | Fabric Data Factory, PySpark |
| Data Transformation | dbt (Data Build Tool), SQL |
| Programming | Python, SQL |
| Data Processing | Pandas, PySpark |
| Machine Learning | Scikit-learn, Python ML libraries |
| Business Intelligence | Power BI |
---

## 3. Data Source

### H&M Personalized Fashion Recommendations Dataset

The project uses the publicly available **H&M Personalized Fashion Recommendations** dataset.

The dataset contains historical customer transactions, customer demographic information, and product/article details from the H&M fashion retail environment.

It provides the necessary information to analyze purchasing behavior, product popularity, customer characteristics, and sales performance.

**Original Dataset:**  
[Kaggle – H&M Personalized Fashion Recommendations](https://www.kaggle.com/competitions/h-and-m-personalized-fashion-recommendations/data)

### Dataset Components

The project primarily uses three datasets.

#### 3.1 Transactions Dataset (`transactions_train.csv`)

Contains historical customer purchasing transactions.

Important columns:

| Column | Description |
|---|---|
| `t_dat` | Date of the transaction |
| `customer_id` | Unique customer identifier |
| `article_id` | Identifier of the purchased article |
| `price` | Transaction price |
| `sales_channel_id` | Sales channel identifier |

This dataset is the primary source for sales analysis, customer purchasing behavior, forecasting, and recommendation modeling.

#### 3.2 Customers Dataset (`customers.csv`)

Contains customer demographic and membership-related information.

Important columns:

| Column | Description |
|---|---|
| `customer_id` | Unique customer identifier |
| `FN` | Fashion News subscription indicator |
| `Active` | Customer activity indicator |
| `club_member_status` | Customer club membership status |
| `fashion_news_frequency` | Fashion News communication frequency |
| `age` | Customer age |
| `postal_code` | Customer postal code |

This dataset supports customer profiling, segmentation, and personalized analytical insights.

#### 3.3 Articles Dataset (`articles.csv`)

Contains product and article information.

Important columns:

| Column | Description |
|---|---|
| `article_id` | Unique article identifier |
| `product_code` | Product code |
| `prod_name` | Product name |
| `product_type_no` | Product type identifier |
| `product_type_name` | Product type |
| `product_group_name` | Product category |
| `graphical_appearance_name` | Product appearance |
| `colour_group_name` | Product colour |
| `perceived_colour_value_id` | Perceived colour value |
| `perceived_colour_master_name` | Main perceived colour |

Additional article attributes are used for product analysis and recommendation-related processing.

---

## 4. Data Engineering Architecture – Medallion Architecture

The project follows the **Medallion Architecture**, which organizes data processing into three logical layers: Bronze, Silver, and Gold.

Each layer has a specific responsibility in transforming raw source data into business-ready analytical datasets.

### Architecture Overview

```text
             H&M DATASETS
                   |
                   v
          MICROSOFT FABRIC
                   |
                   v
        +--------------------+
        |    BRONZE LAYER    |
        |  Raw Data Storage  |
        +--------------------+
                   |
                   v
        +--------------------+
        |    SILVER LAYER    |
        | Cleaned & Validated|
        |        Data        |
        +--------------------+
                   |
                   v
        +--------------------+
        |     GOLD LAYER     |
        | Business-Ready Data|
        |  Star Schema Models|
        +--------------------+
                   |
          +--------+--------+
          |                 |
          v                 v
    DATA WAREHOUSE      AI MODELS
          |                 |
          |        +--------+--------+
          |        |        |        |
          |        v        v        v
          |     Customer  Sales   Product
          |     Segments Forecast Recommendations
          |        |        |        |
          +--------+--------+--------+
                   |
                   v
          POWER BI SEMANTIC MODEL
                   |
                   v
           AI-POWERED DASHBOARD
```

### 4.1 Bronze Layer – Raw Data Ingestion

The Bronze layer is the initial storage layer of the data engineering architecture.

The original H&M CSV datasets are ingested into Microsoft Fabric without applying significant business transformations.

**Activities performed:**

- Ingest the original CSV datasets.
- Store raw transaction, customer, and article information.
- Maintain the original source structure.
- Prepare raw data for subsequent processing.

**Technology:** Microsoft Fabric Lakehouse, Fabric Notebooks, PySpark.

<img width="1917" height="910" alt="image" src="https://github.com/user-attachments/assets/9e6bcce7-4cda-42f4-af6b-7d7e2fcddac9" />

**Notebook:** `NB_HM_Bronze_Ingestion`

### 4.2 Silver Layer – Data Cleaning and Transformation

The Silver layer contains cleaned, standardized, and validated datasets.

The raw data from the Bronze layer is processed to improve data quality and consistency.

**Activities performed:**

- Handle missing values.
- Remove duplicate transaction records based on relevant transaction business columns.
- Standardize data types.
- Clean and validate customer, article, and transaction datasets.
- Preserve meaningful NULL values where appropriate.
- Prepare structured datasets for analytical transformations.

For example, duplicate transaction records are identified using relevant business columns such as:

- `t_dat`
- `customer_id`
- `article_id`
- `price`
- `sales_channel_id`

Missing values in customer membership-related indicator fields are handled according to the transformation rules, while missing customer age values are preserved as NULL.

**Technology:** Microsoft Fabric Lakehouse, PySpark.

<img width="1917" height="911" alt="image" src="https://github.com/user-attachments/assets/207f7c43-383b-424a-97ed-96c8209762e2" />

**Notebook:** `NB_HM_Silver_Transformation`

### 4.3 Gold Layer – Business-Ready Data

The Gold layer contains transformed and business-ready datasets designed for reporting and analytical workloads.

This layer implements dimensional data modeling and prepares data for the data warehouse and downstream AI components.

**Activities performed:**

- Build dimension tables.
- Build fact tables.
- Generate surrogate keys.
- Establish relationships between dimensional tables and fact tables.
- Apply business transformation logic.
- Prepare analytical datasets for Power BI and machine learning.

**Technology:** dbt, SQL, Microsoft Fabric Warehouse.

<img width="1917" height="907" alt="image" src="https://github.com/user-attachments/assets/6579075d-87f9-43d1-8efd-cbf729b2fe6d" />

**Transformation tool:** dbt.

---

## 5. Data Storage Architecture – Microsoft Fabric Lakehouse and Warehouse

The project uses Microsoft Fabric as its centralized data platform.

Two primary storage components are used: Microsoft Fabric Lakehouse and Microsoft Fabric Warehouse.

### 5.1 Microsoft Fabric Lakehouse

<img width="1917" height="910" alt="image" src="https://github.com/user-attachments/assets/d090c50a-68f9-442e-b63b-fc1d3611cf9d" />

**Lakehouse:** `HM_Lakehouse`

A single Lakehouse is used to store both the Bronze and Silver layers.

Instead of creating separate Lakehouses for each processing layer, both layers are logically organized within the same Lakehouse.

This simplifies data management and allows the processing notebooks to access the datasets through a centralized storage environment.

**Bronze Layer:**
- Raw H&M source datasets.
- Original ingested data.

**Silver Layer:**
- `silver_articles`
- `silver_customers`
- `silver_transactions`

The Silver tables contain cleaned and transformed datasets that are used as inputs for downstream processing.

The Lakehouse also supports intermediate and analytical outputs where required by the implemented notebooks.

### 5.2 Microsoft Fabric Warehouse

<img width="1917" height="910" alt="image" src="https://github.com/user-attachments/assets/074903c9-0df0-46f5-abf5-31377dfb560b" />

**Warehouse:** `HM_Analytics_Warehouse`

The Fabric Warehouse provides a structured relational environment for analytical data modeling and SQL-based querying.

It is designed to store the Gold-layer dimensional models and support business intelligence workloads.

The warehouse follows a star schema consisting of a central fact table and related dimension tables.

**Main responsibilities:**

- Store structured Gold-layer data.
- Maintain dimensional data models.
- Support SQL analytical queries.
- Provide data for the Power BI semantic model.
- Support downstream business intelligence analysis.

### Storage Architecture Summary

| Component | Fabric Object | Responsibility |
|---|---|---|
| Bronze | HM_Lakehouse | Raw data |
| Silver | HM_Lakehouse | Cleaned and validated data |
| Gold | HM_Analytics_Warehouse | Dimensional and business-ready data |
| AI outputs | Fabric analytical tables | Predictions, segmentation and recommendations |

---

## 6. Data Warehouse Design – Star Schema

The project uses a dimensional data warehouse design based on the Star Schema approach.

The purpose is to simplify analytical queries and improve the organization of business data.

The central fact table stores sales transaction information, while dimension tables provide descriptive information for analysis.

<img width="772" height="752" alt="H M Data Warehouse (Dark)" src="https://github.com/user-attachments/assets/6af990dc-066c-46a5-a666-be9a6606aa18" />


### 6.1 Fact Table – FactSales

`FactSales` stores transactional sales information.

**Grain:** One row per sales transaction.

Important columns:

| Column | Description |
|---|---|
| `CustomerKey` | Foreign key referencing DimCustomer |
| `ProductKey` | Foreign key referencing DimProduct |
| `DateKey` | Foreign key referencing DimDate |
| `SalesChannelKey` | Foreign key referencing DimSalesChannel |
| `Price` | Transaction price |

The fact table enables analysis of sales performance across customers, products, dates, and sales channels.

### 6.2 Dimension Tables

#### DimCustomer

Stores descriptive customer information.

#### DimProduct

Stores product and article information.

#### DimDate

Provides date-related attributes for time-based analysis.

#### DimSalesChannel

Stores sales channel information.

---

## 7. Data Transformation with dbt

The project uses **dbt (Data Build Tool)** to manage SQL-based data transformations and dimensional modeling.

dbt provides a structured approach to developing, organizing, documenting, and testing SQL transformation models.

Instead of maintaining all transformation queries as independent scripts, dbt organizes them into reusable and maintainable models.

### Responsibilities of dbt

- Define source tables.
- Develop SQL transformation models.
- Organize staging and Gold-layer models.
- Generate dimensional surrogate keys.
- Manage model dependencies.
- Apply data quality tests.
- Document models and columns.

### Important dbt Files

| File | Responsibility |
|---|---|
| `dbt_project.yml` | Main project configuration |
| `_app__sources.yml` | Defines source tables |
| `_app_models.yml` | Documents models and defines data tests |

### dbt Execution

The dbt transformation process is integrated into the Microsoft Fabric pipeline through a dbt Job.

The job executes the configured SQL models and generates the Gold-layer analytical datasets.

---

## 8. Data Pipeline Orchestration

Microsoft Fabric Data Factory pipelines are used to orchestrate the complete data processing workflow.

The pipeline manages dependencies and execution order between ingestion, transformation, machine learning, SQL processing, and Power BI refresh activities.

<img width="1837" height="347" alt="image" src="https://github.com/user-attachments/assets/29f5d11f-4030-407e-829f-9d6b12ad25cd" />


**Pipeline:** `PL_HM_Data_Ingestion`

### Pipeline Activities

| Activity | Responsibility |
|---|---|
| `NB_HM_Bronze_Ingestion` | Ingest raw H&M datasets |
| `NB_HM_Silver_Transformation` | Clean and transform source data |
| `DBT_HM_Gold_Models` | Execute dbt Gold transformations |
| `NB_HM_Customer_Segmentation` | Generate customer segments |
| `01_sales_forecasting` | Generate sales forecasts |
| `Create_dim_customer_ai` | Create/enrich the customer AI dimension using SQL |
| `NB_AI_Product_Recommendations` | Generate product recommendations |
| Semantic Model Refresh | Refresh Power BI analytical data |

The pipeline is designed to automate the end-to-end workflow and reduce the need for manually executing individual processing components.

---

## 9. AI and Machine Learning Components

One of the main objectives of this project is to extend traditional business intelligence with predictive and recommendation-based analytics.

Three AI-powered components are developed and integrated into the analytical environment.

### 9.1 Customer Segmentation

**Objective:** Identify different customer groups based on purchasing behavior.

Customer segmentation helps retailers understand customer characteristics and develop more targeted marketing strategies.

The implementation uses transaction information to derive customer-level behavioral features.

**Data Source:**

- Silver transactions.
- Customer information.
- Gold customer dimension.

**Feature Engineering:**

RFM (Recency, Frequency, Monetary) analysis is used to represent customer purchasing behavior.

| Feature | Description |
|---|---|
| Recency | Time since the customer's most recent purchase |
| Frequency | Number of purchases made by the customer |
| Monetary | Total monetary value of customer purchases |

These features provide a behavioral representation of each customer.

**Machine Learning Workflow:**

1. Extract customer transaction history.
2. Aggregate transaction records at customer level.
3. Calculate RFM features.
4. Prepare and preprocess numerical features.
5. Apply K-means clustering model.
6. Assign cluster identifiers.
7. Interpret and label customer segments.
8. Store the segmentation results for Power BI.

**Analytical Outputs:**

- Customer segment identification.
- Customer purchasing behavior.
- Customer value distribution.
- Customer recency and frequency analysis.
- Segment-level performance comparisons.

**Output:** Customer segmentation analytical table.

The segmentation results can be used to identify high-value customers, frequent buyers, occasional buyers, and customers who may require retention campaigns.

### 9.2 Sales Forecasting

**Objective:** Predict future sales performance using historical transaction information.

Sales forecasting enables retailers to anticipate future revenue trends and make better business decisions.

**Data Source:**

- Silver transactions.
- Historical transaction dates.
- Transaction prices.

**Feature Engineering:**

Historical transactions are aggregated into time-based sales measurements.

The forecasting workflow includes:

1. Extract historical transaction data.
2. Aggregate sales by date or selected time interval.
3. Prepare the time-series dataset.
4. Perform preprocessing and feature preparation.
5. Train the selected forecasting model.
6. Generate future sales predictions.
7. Store the predicted results for analytical reporting.

**Analytical Outputs:**

- Historical sales trends.
- Predicted future revenue.
- Forecast comparisons.
- Expected sales performance.
- Forecast trend visualization.

**Output:** Sales forecasting analytical table.

The forecast results provide forward-looking insights that help retailers plan inventory, evaluate expected revenue, and identify potential changes in sales performance.

### 9.3 Product Recommendation System

**Objective:** Recommend relevant products to customers based on purchasing behavior and product information.

Product recommendations help retailers improve product discovery and create more personalized shopping experiences.

**Data Source:**

- Silver transactions.
- Customer purchasing history.
- Article and product information.

**Machine Learning Workflow:**

1. Extract customer-article transaction information.
2. Prepare customer-product interaction data.
3. Identify purchasing patterns.
4. Generate product recommendation candidates.
5. Calculate recommendation scores.
6. Rank recommended products.
7. Store recommendation results for Power BI.

**Analytical Outputs:**

- Recommended products for customers.
- Recommendation scores.
- Recommendation rankings.
- Product popularity and purchasing patterns.
- Customer-product relationship insights.

**Output:** Product recommendation analytical table.

The recommendation component supports customer-level product discovery and provides insights into products that may be relevant to individual customers.

### AI Component Summary

| AI Component | Business Objective | Main Input | Output |
|---|---|---|---|
| Customer Segmentation | Identify customer groups | Customer transaction behavior | Customer segments |
| Sales Forecasting | Predict future sales | Historical sales data | Revenue forecasts |
| Product Recommendations | Recommend relevant products | Customer-product interactions | Ranked product recommendations |

---

## 10. Power BI – AI-Powered Analytics Dashboard

Power BI is used as the business intelligence and visualization layer.

The dashboard connects to the analytical semantic model and presents historical business performance together with AI-generated insights.

<img width="1747" height="592" alt="image" src="https://github.com/user-attachments/assets/c773ab1b-32de-4764-8d45-f7ba4d9f21b8" />

**Semantic Model:** `SM_HM_Fashion_Analytics`

### Dashboard Objectives

- Provide an overview of clothing store sales performance.
- Analyze customer purchasing behavior.
- Identify customer segments.
- Visualize future sales predictions.
- Present personalized product recommendations.
- Support business decision-making through interactive visualizations.

### Main Analytical Components

#### 10.1 Sales Performance Analysis

Provides an overview of historical retail performance.

<img width="1612" height="912" alt="image" src="https://github.com/user-attachments/assets/8959e46f-05f6-4ff8-9113-cce5a1ad18d2" />


#### 10.2 Customer Analytics

Provides insights into customer purchasing behavior.

<img width="1612" height="917" alt="image" src="https://github.com/user-attachments/assets/1ee7d9a2-7995-4c13-b74a-0d7700c7ced2" />


#### 10.3 Product Performance
Provides insights about product sales

<img width="1616" height="916" alt="Screenshot 2026-12-31 132131" src="https://github.com/user-attachments/assets/aeb935ad-0880-41bf-878c-3b78d713d9de" />

#### 10.4 Sales Channel analysis
Give an overview about physical and online sales

<img width="1613" height="913" alt="Screenshot 2026-12-31 132154" src="https://github.com/user-attachments/assets/cd05e56f-43ec-4966-a690-f57b5f53f50b" />

#### 10.5 Time and Trend analysis
Provides and overview about sales patterns

<img width="1612" height="916" alt="image" src="https://github.com/user-attachments/assets/031134c0-bc34-4c43-b2ae-4327e5474df7" />


#### 10.6 Sales Forecasting Dashboard

Displays the predictions generated by the sales forecasting model.

<img width="1616" height="917" alt="image" src="https://github.com/user-attachments/assets/a07443ed-1554-438f-9cb9-5d22b3d3ec65" />



#### 10.7 Product Recommendation Dashboard

Presents recommended products and their relevance to customers.

<img width="1615" height="915" alt="image" src="https://github.com/user-attachments/assets/99646604-efcc-45c7-8df9-a229282933d2" />

#### 10.8 Customer segmentation Dashboard
Categorize customers according to their purchasing behaviour

<img width="1612" height="916" alt="image" src="https://github.com/user-attachments/assets/003d5a64-d413-4f20-b96e-42ecdb101a38" />

### Dashboard Architecture

```text
Microsoft Fabric Warehouse / Lakehouse
                 |
                 v
       Power BI Semantic Model
                 |
                 v
          Power BI Report
                 |
       +---------+---------+
       |         |         |
       v         v         v
     Sales   Customer   AI Insights
   Analytics Analytics  Dashboard
                           |
                +----------+----------+
                |          |          |
                v          v          v
             Customer    Sales     Product
           Segmentation Forecast Recommendation
```

The dashboard combines descriptive, predictive, and recommendation-based analytics within one business intelligence environment.

---

## 11. End-to-End Project Workflow

The complete project follows this execution sequence:

1. **Data Acquisition:** Obtain the H&M transaction, customer, and article datasets.
2. **Bronze Ingestion:** Load raw datasets into the Microsoft Fabric Lakehouse.
3. **Silver Transformation:** Clean, validate, and standardize the datasets using PySpark.
4. **Gold Transformation:** Use dbt to create business-ready dimensional models.
5. **Data Warehousing:** Organize analytical data using a star schema in Microsoft Fabric Warehouse.
6. **AI Model Development:** Execute customer segmentation, sales forecasting, and product recommendation workflows.
7. **AI Output Storage:** Store generated analytical results in Fabric tables.
8. **Semantic Modeling:** Connect the analytical tables to the Power BI semantic model.
9. **Dashboard Development:** Develop interactive visualizations and AI-powered analytical pages.
10. **Pipeline Orchestration:** Automate the processing workflow using Microsoft Fabric Data Factory.

---

## 12. Repository Structure

The project repository is organized to separate data engineering, data transformation, machine learning, and business intelligence components.

```text
AI-Clothing-Store-Analytics/
│
├── README.md
│
│
│
├── fabric/
│   ├── notebooks/
│   ├── pipeline/
│   └── warehouse/
│
├── dbt/
│   ├── dbt_project.yml
│   ├── packages.yml
│   └── models/
│       ├── mart/
│
│
├── Models/
│
└── Dashboard/
    ├── dashboard.pbix
    └── dashboard.pdf

```

---

## 13. Business Value and Expected Outcomes

The project demonstrates how a modern retail analytics platform can combine data engineering and machine learning to generate actionable business insights.

### Key Business Benefits

**Improved Customer Understanding**

Customer segmentation enables businesses to identify different purchasing patterns and understand customer value.

**Better Sales Planning**

Sales forecasting provides forward-looking revenue insights that support planning and decision-making.

**Personalized Shopping Experience**

Product recommendations help identify products relevant to individual customer purchasing behavior.

**Centralized Data Management**

The Medallion Architecture and dimensional data warehouse provide a structured environment for managing and analyzing retail data.

**Automated Analytical Processing**

Fabric pipeline orchestration connects ingestion, transformation, AI processing, and reporting into a coordinated workflow.

**Data-Driven Decision Making**

Power BI brings historical, predictive, and recommendation-based insights into a unified analytical environment.

---

## 14. Future Enhancements

Potential future improvements include:

- Implementing incremental data loading.
- Implementing Slowly Changing Dimension (SCD) Type 2 for historical customer attribute tracking.
- Adding automated data quality monitoring.
- Comparing multiple machine learning algorithms and optimizing model performance.
- Adding model evaluation and monitoring.
- Implementing automated model retraining.
- Enhancing recommendation personalization.
- Integrating natural-language AI querying for business users.
- Implementing CI/CD for Fabric and dbt development.

---

## 15. Project Summary

This project demonstrates an end-to-end implementation of an AI-powered retail analytics platform using Microsoft Fabric.

By integrating data ingestion, Medallion Architecture, dimensional data warehousing, dbt transformations, machine learning, and Power BI, the solution goes beyond traditional reporting and provides predictive and personalized analytical capabilities.

The project showcases practical applications of:

- Data Engineering
- Data Warehousing
- ETL/ELT Development
- SQL and dbt
- Python and PySpark
- Machine Learning
- Predictive Analytics
- Recommendation Systems
- Business Intelligence
- Microsoft Fabric

**Built as an end-to-end Data Engineering, Data Science, and Business Intelligence project using the H&M Personalized Fashion Recommendations dataset.**
