# Part D: Interactive Dashboard and Executive Summary

[Back to portfolio home](README.md)

**Live dashboard:** [Video Game Sales Analysis Dashboard on Tableau Public](https://public.tableau.com/app/profile/omaro.taylor/viz/VideoGameSalesAnalysisDashboard_17977988062510/VideoGameSalesDashboard)

[![Video game sales dashboard](VideoGameSales_Dashboard.png)](https://public.tableau.com/app/profile/omaro.taylor/viz/VideoGameSalesAnalysisDashboard_17977988062510/VideoGameSalesDashboard)

*Click the image to open the interactive version.*

## What the dashboard contains

| Chart | Chart type | Research question |
|---|---|---|
| Sales Trend by Region | Line (trend) | 4: How do sales vary by year of release? |
| Genre Share of Sales in Each Region | Bar comparison, one panel per region | 1: Which genres sell best in each region? |
| Top 10 Publishers by Region | Stacked bar | 3: Which publishers sell most, and where? |
| Critic Score vs Average Sales per Game | Scatter plot, coloured by critic rating band | 2: Do higher critic scores go with higher sales? |

### Interactive filters

| Filter | Type | Applies to |
|---|---|---|
| Platform | Multi-select dropdown | All four charts |
| Region | Checkboxes | All four charts |
| Age Rating | Multi-select dropdown | All four charts |
| Release Year | Range slider | Sales trend |

The top 10 publisher list re-ranks to match whatever is selected.

## Executive summary

Sales of the 16,716 games in this dataset total 8,918 million units. Where they sell, what sells and how well a game is reviewed all make large differences.

### Top 3 findings

1. **North America is the largest market.** It accounts for 49% of all units sold (4,401 million), ahead of Europe at 27%. Sales by release year peaked in 2008 at 672 million units and have fallen since.
2. **Japan buys different games.** Role-playing games are 27% of Japan's sales but only 8% of North America's and Europe's. Shooters, which are 13% of sales in both of those regions, are only 3% in Japan.
3. **Well-reviewed games sell far more.** Games with a critic score above 80 average 1.53 million units each, almost three times the 0.54 million for games scoring 61–80, and over five times the 0.27 million for games scoring 31–60. This shows an association, not proof that reviews cause sales.

### Recommendations

- **Match the genre to the market.** Lead with action, sports and shooter titles in North America and Europe, and with role-playing games in Japan.
- **Invest in quality.** Aim for critic scores above 80, since sales per game rise sharply above that level.
- **Plan launches around North America first.** It is the largest market for most publishers, with Japan as a separate, genre-specific opportunity.

## Data used

The dashboard uses [VideoGameSales_Tableau.xlsx](VideoGameSales_Tableau.xlsx), prepared from the cleaned tables in [VideoGameSales.xlsx](VideoGameSales.xlsx):

- Each game has one row per region, which makes the region filter and colours possible.
- Square Enix's repeated sales rows were removed, and the duplicate Madden NFL 13 (PS3) record was combined.
- Critic rating bands were recalculated from the numeric score, and scores of 0 (meaning no score) were left blank.
- Games with no recorded year (269) are left out of the trend chart, and the slider stops at 2016 because only four games are dated later.

Totals match the SQL results in [Relational Querying in SQL](RelationalQueryinginSQL.md).
