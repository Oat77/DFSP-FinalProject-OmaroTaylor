# Video Game Sales Analysis

**DFSP Final Project by Omaro Taylor**

An end-to-end analysis of what sells in video games, where it sells and whether good reviews matter. It uses a Kaggle dataset of 16,719 records covering sales by region, critic and user scores, and age ratings.

## Portfolio contents

| Section | What it covers | Files |
|---|---|---|
| **Part A: Problem Definition and Data Dictionary** | Research questions, data source, collection method, data types, keys and data quality | [Read Part A](ProblemDefinitionAndDataDictionary.md) |
| **Part B: Data Cleaning, Transformation and Statistics in Excel** | Cleaning log, calculated columns, descriptive statistics, outlier and charts | [Read Part B](DataCleaningAndStatistics.md) · [Workbook](VideoGameSales.xlsx) |
| **Relational Querying in SQL** | Data model, table creation and analysis queries | [Read SQL section](RelationalQueryinginSQL.md) · [Table script](VideoGameSales_FreeSQL.sql) · [Queries](VideoGameSales_Queries.sql) |
| **Part D: Interactive Dashboard and Executive Summary** | Tableau Public dashboard with four chart types and four filters, top findings and recommendations | [Read Part D](InteractiveDashboard.md) · [Live dashboard](https://public.tableau.com/app/profile/omaro.taylor/viz/VideoGameSalesAnalysisDashboard_17977988062510/VideoGameSalesDashboard) |
| **Part E: Data Ethics and Bias Audit** | Critical reflection on sampling bias, collection limitations, missing populations and ethical risks | [Read Part E](DataEthicsAndBiasAudit.md) |

## Research questions

1. Which genres and platforms sell best in each region?
2. Do higher critic or user scores go with higher sales?
3. Which publishers have the highest total sales, and in which regions are they strongest?
4. How do sales vary by year of release and age rating?

## Dashboard

[![Video game sales dashboard](VideoGameSales_Dashboard.png)](https://public.tableau.com/app/profile/omaro.taylor/viz/VideoGameSalesAnalysisDashboard_17977988062510/VideoGameSalesDashboard)

## Key findings so far

- **Genre:** Action sells best in North America and Europe, but Role-Playing is the top genre in Japan.
- **Critic scores:** games rated Excellent average 1.53 million copies, against 0.54 million for Good and 0.27 million for Poor.
- **Publishers:** Nintendo has the highest total sales, at 1,788.81 million copies, and is far ahead of the other top publishers in Japan.
- **Outlier:** Wii Sports sold 82.53 million copies, more than twice as many as any other game.

## Data source

[Video Game Sales with Ratings](https://www.kaggle.com/datasets/rush4ratio/video-game-sales-with-ratings) on Kaggle, with sales from VGChartz and ratings from Metacritic.

## Tools

Excel with Power Query, Oracle SQL Developer Data Modeler, Oracle FreeSQL, and Tableau Public.
