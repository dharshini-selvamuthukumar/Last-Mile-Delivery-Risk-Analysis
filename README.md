# 🚚 Last-Mile Delivery Risk & Customer Experience Intelligence System

> An end-to-end data analytics project focused on analysing last-mile delivery performance, identifying delivery risks, understanding customer experience, and generating actionable business insights using Excel, Power Query, MySQL, and Power BI.

---

## 📖 Project Overview

The **Last-Mile Delivery Risk & Customer Experience Intelligence System** is an end-to-end data analytics project designed to evaluate delivery operations and customer experience in an e-commerce environment.

Last-mile delivery plays a crucial role in customer satisfaction and overall business performance. Delays, unsuccessful deliveries, inefficient logistics, and poor delivery experiences can negatively affect customer trust and business growth.

This project analyses e-commerce order information, delivery timelines, customer details, seller performance, payment information, product details, and customer reviews to understand delivery performance and identify potential operational risks.

The project follows a structured analytical workflow using Microsoft Excel, Power Query, MySQL, and Power BI. Data is cleaned and transformed, organised into relational database tables, validated using SQL, and visualised through interactive Power BI dashboards.

---

## ❗ Business Problem / Problem Statement

E-commerce businesses depend on efficient last-mile delivery to ensure timely order fulfilment and customer satisfaction.

However, businesses may face challenges such as:

- Delayed deliveries and missed estimated delivery dates.
- Differences between estimated and actual delivery timelines.
- Delivery performance variations across locations.
- Customer dissatisfaction due to delivery-related issues.
- Differences in seller and product performance.
- Difficulty identifying operational bottlenecks using raw data.

The key business problem is to understand how delivery performance, order characteristics, geographical factors, and customer experience relate to one another.

This project aims to transform raw e-commerce data into meaningful insights that can help businesses monitor delivery performance, identify potential risks, and improve customer experience.

---

## 🎯 Project Objectives

- 🚚 Analyse overall last-mile delivery performance.
- ⏱️ Identify delayed and on-time deliveries.
- 📦 Understand order fulfilment and delivery trends.
- 📍 Analyse delivery patterns across geographical locations.
- 👥 Evaluate customer behaviour and experience.
- ⭐ Analyse customer review scores and feedback.
- 🏪 Understand seller-level performance.
- 💳 Examine payment patterns and order values.
- 🔎 Identify potential delivery risk factors.
- 📊 Develop interactive dashboards for business monitoring.
- 💡 Generate data-driven recommendations to improve logistics efficiency and customer satisfaction.

---

## 🧰 Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| 📗 Microsoft Excel | Initial data inspection and preparation |
| 🔄 Power Query | Data cleaning and transformation |
| 🗄️ MySQL | Database creation, relational modelling and SQL analysis |
| 📊 Power BI | Data modelling, DAX calculations and interactive dashboards |
| 🧮 DAX | Business calculations and analytical measures |
| 🔗 GitHub | Project documentation and version control |

---

## 📂 Dataset Overview

This project uses an e-commerce dataset containing approximately **100,000 original order records** distributed across 9 related tables.

The dataset provides information about orders, customers, products, sellers, payments, reviews, and geographical locations.

### Dataset Tables

| Table Name | Description |
|---|---|
| Orders | Order details and delivery timestamps |
| Customers | Customer information and geographical identifiers |
| Order Items | Product quantities, seller details and item prices |
| Order Payments | Payment types, values and instalments |
| Order Reviews | Customer review scores and feedback |
| Products | Product categories and physical attributes |
| Sellers | Seller information and locations |
| Geolocation | Geographical coordinates and postal codes |
| Product Category Translation | Product category name translations |

**Dataset Size:** Approximately 100,000 original order records.

*Note: Individual table record counts may differ.*

---

## 🔄 Project Workflow

```text
             📂 Dataset Collection
                      |
                      ↓
             🔎 Data Understanding
                      |
                      ↓
             📗 Excel Data Inspection
                      |
                      ↓
             🔄 Power Query Cleaning
                      |
                      ↓
             🗄️ MySQL Database Creation
                      |
                      ↓
             📥 Importing 9 Data Tables
                      |
                      ↓
             🔑 Primary & Foreign Keys
                      |
                      ↓
             🔗 Relational Data Modelling
                      |
                      ↓
             🔍 SQL Data Validation
                      |
                      ↓
             📊 Power BI Data Connection
                      |
                      ↓
             🧮 DAX Measures & KPIs
                      |
                      ↓
             📈 Five Interactive Dashboards
                      |
                      ↓
             💡 Business Insights
                      |
                      ↓
             📝 Final Documentation
```

---

## 🔬 Methodology

### 1. 📗 Data Understanding & Inspection

The original dataset was examined to understand its structure, columns, data types, record counts, and relationships between tables.

### 2. 🧹 Data Cleaning & Transformation

Microsoft Excel and Power Query were used to prepare the datasets.

Key activities included:

- Identifying missing and NULL values.
- Checking duplicate records.
- Removing unwanted columns.
- Renaming columns for consistency.
- Correcting data types.
- Standardising column formats.
- Handling inconsistent values.
- Validating unique identifiers.
- Preparing individual tables for database loading.

### 3. 🗄️ Database Management Using MySQL

MySQL was used to organise the cleaned datasets into a relational database.

Key activities included:

- Database creation.
- Table creation and data loading.
- Selecting appropriate data types.
- Primary key identification.
- Foreign key implementation.
- Table relationship validation.
- Data integrity checks.
- Creating analytical SQL views.
- SQL-based analysis.

### 4. 🔍 SQL Data Analysis

SQL views are used to organise data for delivery performance and risk analysis.

The project includes the following analytical views:

| SQL View | Purpose |
|---|---|
| `vw_delivery_risk_analysis` | Analyse delivery risks and potential delays |
| `vw_order_level_analysis` | Organise order-level information for analysis |
| `vw_delivery_analysis` | Analyse delivery performance and timelines |

Additional analysis areas include:

- Order and delivery performance.
- Estimated versus actual delivery dates.
- On-time and delayed delivery patterns.
- Customer review analysis.
- Seller performance.
- Payment analysis.
- Geographical delivery patterns.
- Aggregation and percentage calculations.
- Joins across relational tables.

### 5. 📊 Power BI Data Modelling

Power BI is used to connect the prepared datasets and establish relationships between the tables.

The data model supports analysis across orders, customers, products, sellers, payments, reviews, and geographical information.

### 6. 🧮 DAX Calculations

DAX measures are developed to calculate important business indicators and support interactive reporting.

### 7. 📈 Interactive Dashboard Development

Five Power BI dashboard pages were developed to provide different perspectives of last-mile delivery operations, business performance, customer experience, and seller and regional analysis.

---

## 📊 Power BI Dashboard

The project includes **five interactive Power BI dashboard pages**, designed to provide comprehensive insights into delivery operations, customer experience, seller performance, and regional trends.

### 🏠 1. Home Page

The landing page provides an overview of the analytics project with navigation to the different dashboard sections.

**Key Features:**
- Project introduction.
- Interactive dashboard navigation.
- Easy access to analytical sections.
- Professional dashboard interface.

### 📊 2. Executive Overview

Provides a high-level summary of overall business and delivery performance through key performance indicators and visualisations.

**Focus Areas:**
- Overall order performance.
- Key business KPIs.
- Delivery status distribution.
- Order and sales trends.
- High-level business performance.

**Business Questions:**
- What is the overall business performance?
- How many orders are processed?
- What is the overall delivery performance?
- What important patterns can be identified from the KPIs?

### 🚚 3. Delivery Performance & Delays Analysis

Focuses on evaluating delivery efficiency and identifying potential delivery-related risks.

**Focus Areas:**
- On-time and delayed deliveries.
- Estimated versus actual delivery dates.
- Delivery time analysis.
- Delivery performance trends.
- Geographical delivery patterns.
- Potential delivery bottlenecks.

**Business Questions:**
- What percentage of orders are delivered on time?
- How frequently do delivery delays occur?
- How does actual delivery compare with estimated delivery?
- Which geographical patterns indicate potential delivery risks?

### 👥 4. Customer Experience

Analyses customer experience and satisfaction through customer reviews and order-related information.

**Focus Areas:**
- Customer review score distribution.
- Average review scores.
- Customer satisfaction patterns.
- Review trends.
- Customer-related order trends.

**Business Questions:**
- How do customers rate their overall shopping experience?
- What is the distribution of customer review scores?
- What patterns can be identified in customer feedback?
- How can customer experience be improved?

### 🏪 5. Sellers & Regional Analysis

Examines seller-level performance and geographical patterns to understand variations in business operations.

**Focus Areas:**
- Seller performance analysis.
- Regional order distribution.
- Geographical delivery patterns.
- Seller-related order trends.
- Regional business performance.

**Business Questions:**
- Which sellers contribute to higher order volumes?
- How does seller performance vary?
- Which regions have higher order activity?
- What geographical patterns can be identified in delivery operations?

---

## 🖼️ Dashboard Preview

The following screenshots showcase the five interactive Power BI dashboard pages developed as part of this project.

### 🏠 Home Page

![Home Page](Images/home-page.png)

### 📊 Executive Overview

![Executive Overview](Images/executive-overview.png)

### 🚚 Delivery Performance & Delays Analysis

![Delivery Performance](Images/delivery-performance.png)

### 👥 Customer Experience

![Customer Experience](Images/customer-experience.png)

### 🏪 Sellers & Regional Analysis

![Sellers and Regional Analysis](Images/sellers-regional-analysis.png)

---

## 💡 Key Insights & Business Recommendations

The project is designed to generate insights across the following areas:

- 🚚 Delivery performance and order fulfilment.
- ⏱️ Estimated versus actual delivery timelines.
- 📦 Delayed delivery patterns.
- 📍 Geographical delivery performance.
- ⭐ Customer review score distribution.
- 👥 Customer experience and satisfaction.
- 🏪 Seller performance patterns.
- 💳 Payment and order-value trends.

### Potential Business Recommendations

- Improve monitoring of orders at risk of late delivery.
- Identify geographical areas requiring logistics improvements.
- Monitor estimated and actual delivery differences.
- Evaluate seller performance to identify operational gaps.
- Use customer reviews to identify areas for service improvement.
- Develop data-driven strategies to improve delivery reliability.

*Final recommendations should be supported by the actual findings from the completed analysis.*

---

## 🗂️ Repository Structure

```text
Last-Mile-Delivery-Analytics/
│
├── 📂 Dataset/
│   ├── Raw_Data/
│   └── Cleaned_Data/
│
├── 📂 MySQL/
│   ├── vw_delivery_risk_analysis.sql
│   ├── vw_order_level_analysis.sql
│   └── vw_delivery_analysis.sql
│
├── 📂 PowerBI/
│   └── Delivery_Analytics.pbix
│
├── 📂 Images/
│   ├── home-page.png
│   ├── executive-overview.png
│   ├── delivery-performance.png
│   ├── customer-experience.png
│   └── sellers-regional-analysis.png
│
├── 📄 README.md
└── 📄 .gitignore
```

*The MySQL folder represents the three analytical SQL views used in the project. Save their SQL definitions using the corresponding filenames when uploading them to GitHub.*

---

## 🧠 Skills Developed & Key Learnings

### 📗 Excel & Power Query
- Data inspection and profiling.
- Data cleaning and transformation.
- Missing-value handling.
- Duplicate identification.
- Data type correction.
- Data validation.

### 🗄️ MySQL & SQL
- Relational database management.
- Table creation and data loading.
- Primary and foreign keys.
- Database relationships.
- SQL joins.
- Aggregate functions.
- SQL views creation.
- Data validation and analysis.

### 📊 Power BI
- Data modelling.
- Relationship management.
- DAX calculations.
- KPI development.
- Interactive visualisation.
- Dashboard design.
- Business intelligence reporting.

### 💼 Business & Analytical Thinking
- Understanding business problems.
- Translating business requirements into analytical questions.
- Identifying operational patterns.
- Interpreting customer experience metrics.
- Developing data-driven recommendations.

---

## 🔮 Future Improvements

- 🐍 Integrate Python for advanced exploratory data analysis.
- 📈 Perform statistical analysis of delivery-related factors.
- 🤖 Explore machine learning for delivery delay prediction.
- 🚨 Develop predictive delivery risk indicators.
- 🔄 Implement automated data refresh.
- ☁️ Explore cloud-based analytics and reporting.

---

## 🚀 Project Status

**Power Query:** Completed  
**Data Cleaning:** Completed  
**Power BI Dashboards:** Completed (5 Pages)  
**MySQL:** Analytical Views Created  
**Advanced Analytics:** Planned

---

## ✅ Conclusion

The Last-Mile Delivery Risk & Customer Experience Intelligence System demonstrates how data analytics can transform raw e-commerce data into meaningful business insights.

By combining Excel, Power Query, MySQL, and Power BI, the project creates a structured approach to understanding delivery operations, identifying potential risks, and evaluating customer experience.

The five interactive dashboard pages provide different perspectives of business performance, delivery efficiency, customer satisfaction, and seller and regional patterns.

The ultimate goal is to support better operational monitoring, improve delivery reliability, and help e-commerce businesses make informed, data-driven decisions.

---

## 👩‍💻 Author

**Dharshini S**

Aspiring Data Analyst | CSE Graduate

Skills: Excel | Power Query | MySQL | Power BI

---

⭐ If you find this project interesting, feel free to explore the repository!
