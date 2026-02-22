# 🎬 Strategic Analysis of Netflix Content Distribution (2009–2021)


An end-to-end data analytics project analyzing Netflix’s content mix, growth trends, audience targeting, duration strategy, and content concentration using Excel, Python, SQL, and Power BI.

---

## 📖 Overview

This project analyzes Netflix’s content catalog from 2009 to 2021 to evaluate its strategic content investment decisions. The study examines content distribution across Movies and TV Shows, identifies geographic and genre concentration risks, evaluates duration strategies, and assesses audience targeting patterns.

The project follows a complete analytics workflow:
- Data Cleaning (Excel & Python)
- Business Problem Solving (SQL)
- Interactive Dashboard Development (Power BI)

---

## 🎯 Problem Statement

To analyze Netflix’s content distribution strategy by evaluating:

- The proportion and growth trends of Movies vs TV Shows  
- Content concentration across countries, genres, and directors  
- Duration dominance (short-form movies vs long-format series)  
- Audience targeting strategy based on rating segmentation  

The objective is to determine whether Netflix’s content portfolio reflects a strategic emphasis and identify potential imbalances in content investment.

---

## 📊 Dataset

The dataset consists of 8,764 Netflix titles with the following key attributes:

- Show ID  
- Type (Movie / TV Show)  
- Title  
- Director  
- Country  
- Date Added  
- Release Year  
- Rating  
- Duration  
- Genre (listed_in)  

### What Was Done:

- Cleaned missing and inconsistent values  
- Converted date formats and extracted year features  
- Extracted numeric duration values  
- Created duration buckets and season groups  
- Built audience segmentation logic (Kids / Teens-Family / Adults / Unrated)   
- Structured dataset for SQL and Power BI modeling  

---

## 🛠 Tools & Technologies

- **Microsoft PowerPoint** → Designed custom dashboard background layout (Logo, Branding, Navigation Buttons)
- **Microsoft Excel** → Initial data cleaning and validation  
- **Python (Pandas & Numpy)** → Data transformation and feature engineering  
- **SQL** → Solved 15 key business problems  
- **Power BI** → Built 5 interactive dashboards  
- **DAX** → KPI measures and calculated columns  
- **Generative AI Tools** → Assisted in query refinement, analytical structuring, and dashboard ideation

---

## 🔬 Method

### 1️⃣ Data Cleaning & Preparation
- Handled missing values  
- Standardized date formats and numeric fields 
- Extracted numeric duration and seasons from text column  
- Created derived columns (Added Year, Audience Segment, Duration Groups, Season Groups)

### 2️⃣ SQL Business Problem Solving
Solved 15 strategic business questions including:
- Content mix distribution
- Growth trend analysis
- Genre & director concentration
- Duration dominance
- Audience targeting distribution
- Content age analysis
- Country contribution analysis

### 3️⃣ Power BI Dashboard Development
Imported cleaned dataset into Power BI and developed 5 interactive dashboards with:
- KPI Cards
- Trend Analysis Charts
- Concentration Analysis
- Slicers & Drilldowns
- Navigation Buttons
- Custom dashboard background (including Netflix logo, branding elements, and navigation boxes) was designed using Microsoft PowerPoint and integrated into Power BI for a professional visual layout.

Throughout the project, Generative AI tools were leveraged to assist in analytical structuring, SQL query refinement, and dashboard ideation, with all outputs independently validated and implemented by the author.

---

## 🧠 SQL Business Questions Solved
1. Is Netflix more focused on Movies or TV Shows?  
2. How has Netflix expanded its content library over time? 
3. Is there a strategic shift toward TV Shows over time?  
4. Is content geographically concentrated? 
5. Are certain genres dominating the catalog? 
6. Is Netflix dependent on a few directors?
7. Are shorter movies dominating? 
8. What % of movies are under 120 minutes?
9. Are most TV shows single-season?
10. Is Netflix focused more on adults or family audiences?
11. What proportion of Netflix content is adult-oriented?
12. Is Netflix focusing on recent releases?
13. How deep is Netflix’s classic content library?
14. Are Movies more adult-focused than TV Shows?
15. Which content type is growing faster?

*(SQL scripts included in repository)*

---

## 🔎 Key Insights

### 📊 Content Distribution
- Movies constitute ~69% of total catalog.
- TV Shows represent ~31%, but show accelerated growth post-2016.
- Proportion of TV Shows increased significantly in recent years, indicating a strategic shift toward retention-focused content.

### 🌍 Content Risk Concentration
- USA contributes ~36.9% of total titles — high geographic concentration.
- Significant genre clustering observed in top categories.
- Certain directors contribute disproportionately to total content.

### ⏳ Duration Strategy
- Average Movie Duration ≈ 99 minutes.
- 81.8% of movies fall within 0–120 minute range.
- Average TV Show Seasons ≈ 1.75.
- 67% of TV Shows are single-season, indicating limited series experimentation.

### 🎯 Audience Targeting
- Adult-rated content accounts for ~46% of catalog.
- Kids content only ~10%.
- Platform shows strong adult-focused strategy.
- TV Shows show slightly higher diversification in audience targeting compared to Movies.

---

## 📊 Dashboards / Model / Output

### 1️⃣ Overall Performance Dashboard
- Total Titles KPI
- Country Concentration (Top 10)
- Director Concentration (Top 10)
- Genre Distribution
- Geographic Risk Analysis

### 2️⃣ Movies vs TV Shows Dashboard
- Content Mix Pie Chart
- Growth Over Time (Dual Axis Line Chart)
- Proportion Shift Over Time (100% Stacked)
- Country-wise Type Comparison

### 3️⃣ Duration Strategy Dashboard
- Average Movie Duration KPI
- Average TV Seasons KPI
- Movie Duration Distribution
- TV Season Distribution
- Trend of Duration/Seasons Over Time

### 4️⃣ Audience Targeting Strategy Dashboard
- Adult vs Kids KPI
- Audience Distribution Donut Chart
- Audience Trend Over Time
- Audience Distribution by Country & Type

---

## ▶️ How to Run This Project

1. Download and open the `.pbix` Power BI file.
2. Ensure dataset loads properly.
3. Use the navigation buttons at the top to switch between dashboards.

⚠️ Important:  
Hold the **CTRL key** and then click on any of the 4 navigation buttons to switch between dashboards.

4. Use slicers (Country, Release Year, Type, Genre, Rating) to interactively explore insights.

---

## 📈 Result & Conclusion

The analysis reveals that while Netflix maintains a movie-heavy catalog, there is a noticeable strategic shift toward TV Shows in recent years. The platform demonstrates moderate geographic concentration risk, strong adult audience focus, and a preference for short-to-mid length movies and limited-season series.

Overall, Netflix appears to be evolving toward a retention-driven content strategy while maintaining a diversified global content library.

---

## 🚀 Future Work

- Incorporate IMDb ratings or user engagement metrics
- Build predictive model to forecast future content mix
- Develop automated ETL pipeline
- Deploy dashboard to Power BI Service
- Apply clustering to identify content segments

---

## 👤 Author and Contact

**Rohan Verma**  
Data Analyst  

📧 Email: rohanverma102000@gmail.com  
🔗 LinkedIn: https://www.linkedin.com/in/rohan-verma-2011291ab/  
💻 GitHub: https://github.com/rohanverma10 

---