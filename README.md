# AHMED MUSTEFA - DATA ANALYST PORTFOLIO 

 ## ABOUT ME
 
Hi, I'm Ahmed 👋

I'm an aspiring data analyst focused on turning raw data into meaningful business insights.

I'm developing practical skills in data cleaning, analysis, and visualization through hands-on projects using real-world business scenarios.

## TABLES OF CONTENTS

1. [About Me](#about-me)
   

2. [Education](#education)
   

4. [Projects](#projects)
 

5. [Contact](#contact)

### Education

**High School Diploma**  
Graduated: 2024

**Additional Learning**
- Self-directed learning in Data Analytics.
- Practical training in Excel, SQL, Power BI, and Power Query.
- Hands-on projects focused on retail sales and customer purchasing behavior.

### 🛠️ Technical Skills

- Excel: Data Cleaning, Formulas, PivotTables

- SQL: Joins, CTEs, Aggregations, Window Functions

- Power BI: Power BI: Interactive dashboards
            Currently developing: Data modeling and DAX
  
- Power Query: Data Transformation and Cleaning

 ### 🎯 Current level

- Improving SQL querying and analytical skills.
- Building business-focused data analytics projects.
- Building interactive Power BI dashboards and developing my data modeling and DAX skills.
# Projects
### In this section I will list data analytics projects briefly describing the technology stack used to solve cases 

## Retail Sales Analysis

#### Description 

- The provided dataset contains raw retail sales records that may include missing customer information, inconsistent date formats, incomplete transaction details, and other data inconsistencies.

- Management needs a reliable view of business performance to understand which products generate the most revenue, how different cities and sales channels perform, and how sales change over time.

- The objective of this project is to investigate the raw data, identify and address data quality issues, and transform it into meaningful business insights using Excel, Power Query, and Power BI.

![dataset](Dataset.png)

**FILES**:

#### EXCEL
[RAW/CLEANED DATASET](finalproject1.xlsx)

#### POWER BI
[RETAIL_SALES_ANALYSIS](RETAIL_SALES_ANALYSIS.pbix)

#### Goal 
Transform messy retail sales data into a reliable dataset ready for analysis.

**Objectives**:

1. Identify and handle missing values.
2. Investigate inconsistent date formats and invalid dates.
3. Check duplicate records and data inconsistencies.
4. Standardize customer, product and location information.
5. Validate quantities, prices and sales amounts.
6. Prepare a clean dataset for business analysis.
   
**Business question**:

- Are there missing or inconsistent sales records?
- Are sales dates valid and reliable?
- Are product quantities and prices accurate?
- Can the dataset be trusted for reporting?
  
#### Skills Required 
Data Cleaning, Formulas, PivotTables , PivotCharts , Power BI dashboard

#### Technology
Excel . Power BI

#### Results

- Identified data quality issues involving inconsistent dates, missing customer information, and incomplete sales records. These issues require further investigation and data-quality improvements.

![Datalogquality](datalogquality.png)

- Total recorded revenue was SAR 121,901.40.
- Furniture was the highest-revenue category at SAR 84,182.50. Stationery was the lowest at SAR 2,196.25.
- Standing Desk (P106) generated the most revenue at SAR 51,975.00. Notebook Pack (P103) generated the least at SAR 2,196.25.

![Revenuebysales](Revenuebysales.png)


- May 2026 was the highest-revenue month at SAR 22,944.15. November 2026 was the lowest at SAR 40.50, with one recorded order.

![monthlyrevenue](MonthlyRevenue.png)

- Makkah had the highest revenue at SAR 37,798.65. Unknown had the lowest at SAR 859.70.

![Revenuebycity](Revenuebycity.png)

- The Online channel generated the most revenue at SAR 47,771.60. The Store channel generated the least at SAR 35,583.40.

![Revenuebysaleschannel](Revenuebysaleschannelpng.png)

- Total units sold: 603 . The average unit price is 252.45

![Retailsalesdashboard](Retailsalesdashboard.png)

- ### Business Recommendations
 
- #### Standing Desk revenue was much higher than Notebook Pack revenue, but revenue alone does not show whether a product is more profitable or whether the difference is driven by price or sales volume. Before making pricing or inventory decisions, management should:

1. Review profit margins by product and category. Higher revenue does not necessarily mean higher profit.
2. Compare units sold and average selling prices to understand whether Standing Desk’s higher revenue comes from selling more units, a higher price, or both.
3. Review inventory availability and turnover before changing stock allocation.
4. Investigate the data quality issues—especially inconsistent dates, missing customer information, and incomplete sales records—so future comparisons are more reliable.
## Repeat Purchase Analysis

**FILES**:

#### EXCEL
[repeatpurchaserawdataset](repeatpurchaserawdatasetcopy.xlsx)

#### SQL
[REPEATEDPURCHASESQA](REPEATEDPURCHASESQA.sql)

#### Power BI DASHBOARD
[RepeatedpurchasesReport](RepeatedpurchasesReport.pbix)


#### Description

The company wants to understand whether customers return to make additional purchases after their initial transaction.


![repeatedpurchasesdataset](repeatedpurchasesrawdatasetcopy.png)



However, before meaningful analysis can take place, the raw dataset needs to be investigated. It may contain missing information, inconsistent formats, and other data quality issues that could affect the reliability of the analysis.

**Management wants to understand**:
- How many customers make repeat purchases?
- How much do returning customers spend?
- How long does it take customers to purchase again?
- Which products are frequently purchased again?
- What proportion of customers return to make another purchase?
  
The purpose is to turn the raw transaction data into reliable information that helps management understand customer retention and purchasing behaviour.

#### Goal

Analyzing customer repeat purchasing behaviour using Excel, Power Query, and SQL. Investigating customer retention, purchase frequency, spending patterns, and product repurchases to uncover insights that support better business decisions.


**Objectives**:

1. Improve the quality and reliability of the customer transaction dataset.



2. Identify customers who make repeat purchases.



3. Examine customer spending and purchasing frequency.



4. Understand the time between a customer's purchases.


5. Identify products and patterns associated with repeat purchasing.
   
  
#### Excel — Data Cleaning & Preparation

**Objective**:

Prepare the raw repeat-purchase dataset for reliable analysis by identifying inconsistencies, correcting data formats, investigating missing values, and documenting every transformation.

1	Are there missing values in important columns?
2	Are customer IDs and transaction IDs consistently formatted?
3	Are purchase dates stored in a consistent date format?
4	Are there duplicate transaction records?
5	Are product names and categories consistent?
6	Are quantities and prices valid?
7	Are there any unusual or potentially invalid records?
8	Can the dataset be prepared for SQL analysis without losing important information?

**Documentation Requirements**:

- Record the original data quality issues.
- Document every cleaning transformation.
- Explain why each correction was necessary.
- Preserve the raw dataset separately.
- Export the cleaned dataset for SQL analysis.



#### SQL — Customer Behaviour & Repeat Purchase Analysis  

**SQL business question**

1. How many unique customers and orders are there?

2. How many purchases did each customer make?

3. Who are the repeat customers?

4. What percentage of customers return?

5. How much revenue does each customer generate?

6. What percentage of revenue comes from returning customers?

7. Which products generate the most revenue?

8. Which city has the highest revenue?

9. What was each customer's first purchase?

10. How many days pass between consecutive purchases?

11. How do customers rank by total spending?

12. What is the cumulative spending for each customer?

#### Skills Required 
Data Cleaning, Formulas, Window Functions , CTE , Power BI dashboard

#### Technology

Tools: Excel , SQL , Power BI, Power Query, DAX (with AI assistance)
What I did: Cleaned and explored the data, built an interactive dashboard, and used AI assistance while developing some DAX calculations.


#### Results

1. **Strong customer retention:** Returning customers generated SAR 257.1K in revenue, significantly exceeding the $17.23K generated by newer customers.

2. **Furniture leads revenue generation:** The Furniture category generated $170.48K, making it the highest-revenue category.

3. **Standing Desk leads individual products:** Standing Desk generated approximately $95.70K, followed by Office Chair at approximately $74.78K.

4. **Returning customer base:** The analysis identified 36 returning customers, highlighting the importance of customer retention to overall revenue.

![Repeatedpurchaseanalysisdashboard](Repeatedpurchaseanalysisdashboard.png)



### Business Recommendations

### Management should prioritize:

1. **Customer retention:** Returning customers generate the vast majority of revenue, making customer retention a key business priority.

2. **Customer conversion:** The business should investigate strategies to convert first-time buyers into repeat customers, increasing the returning customer base and encouraging long-term revenue growth.


### Contact

- Ahmedmustefa316@gmail.com
