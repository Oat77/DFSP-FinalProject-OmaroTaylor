# Part B: Data Cleaning, Transformation and Statistics in Excel

[Back to portfolio home](README.md)

**Workbook:** [VideoGameSales.xlsx](VideoGameSales.xlsx) (GitHub cannot preview it, so download it to view)

## Where to find each requirement

| Requirement | Workbook tab |
|---|---|
| Raw data | `VideoGameSales(raw)`: 16,719 rows, 16 columns, unedited |
| Cleaned data | `VideoGameSales(cleaned)`: 16,717 rows, 16 columns |
| Cleaning log | `Cleaning and Modelling Log` |
| Calculated columns | `Games` and `Regional_Sales` |
| Descriptive statistics, outlier and charts | `Statistics` |

## Cleaning log
All steps were done in Power Query, so they are saved in the workbook and can be refreshed to repeat the cleaning.

### Duplicates and rows removed

| Action | Rows affected |
|---|---|
| Removed rows with a blank `Name` | 2 |
| Removed duplicate games in `Games`, matching on `Name`, `Platform`, `Year_of_Release` and `Genre` (Madden NFL 13 on PS3) | 1 |
| Removed repeated publisher names to build `Publishers` | 582 publishers kept |

### Missing values handled

| Column | Treatment | Values changed |
|---|---|---|
| `Critic_Score` | Blank became 0 | 8,580 |
| `Critic_Count` | Blank became 0 | 8,580 |
| `User_Score` | Blank became 0 | 6,702 |
| `User_Score` | `tbd` became 0 in `Games` | 2,425 |
| `User_Count` | Blank became 0 | 9,127 |
| `Developer` | Blank became `Unlisted` | 6,621 |
| `Rating` | Blank became `Unrated` | 6,767 |

A 0 in a score column means "no score", so those games are left out when scores are analysed. Missing years and publishers were left as `N/A`.

### Formats standardized

| Action | Reason |
|---|---|
| Set the five sales columns to number | Allows totals and averages |
| Set `User_Score` to number in `Games` | Allows scores to be compared |
| Trimmed and cleaned text columns | Removes extra spaces, including those in 29 game names |

## Calculated columns

| Table | Column | Functions | Logic |
|---|---|---|---|
| `Games` | Game Age | IFERROR, YEAR, TODAY | Current year minus year of release, or 0 when the year is missing |
| `Games` | Critic Rating Band | Nested IF | Above 80 Excellent, above 60 Good, above 30 Poor, above 0 Extremely Poor, otherwise Not Rated |
| `Regional_Sales` | Genre | XLOOKUP | Finds the genre in `Games` using `Game_ID` |
| `Regional_Sales` | Publisher Name | VLOOKUP | Finds the publisher in `Publishers` using `Pub_ID` |
| `Regional_Sales` | Popularity Rating | Nested IF | Global sales below 30 million cold, below 60 million warm, otherwise hot |

## Descriptive statistics: global sales (millions of units)

The `Regional_Sales` tab holds 236 repeated rows, because Square Enix is listed twice in `Publishers`. The second column shows the same statistics without them.

| Statistic | Workbook (16,953 rows) | Without repeated rows (16,717 rows) |
|---|---|---|
| Mean | 0.535 | 0.533 |
| Median | 0.17 | 0.17 |
| Mode | 0.02 | 0.02 |
| Standard deviation | 1.540 | 1.548 |
| Minimum | 0.01 | 0.01 |
| Maximum | 82.53 | 82.53 |

The mean is about three times the median, so sales are strongly skewed by a small number of very large sellers.

### Chart 1: Distribution of game sales across bands

| Band (millions) | Workbook count | Without repeated rows |
|---|---|---|
| 0–0.1 | 6,357 | 6,306 |
| 0.1–0.25 | 3,878 | 3,830 |
| 0.25–0.5 | 2,693 | 2,645 |
| 0.5–1 | 1,928 | 1,880 |
| 1–5 | 1,887 | 1,849 |
| Over 5 | 210 | 207 |

About 60% of records sold 0.25 million copies or fewer.

### Chart 2: Top 10 games by units sold

| Rank | Game | Units sold (millions) |
|---|---|---|
| 1 | Wii Sports | 82.53 |
| 2 | Super Mario Bros. | 40.24 |
| 3 | Mario Kart Wii | 35.52 |
| 4 | Wii Sports Resort | 32.77 |
| 5 | Pokemon Red/Pokemon Blue | 31.37 |
| 6 | Tetris | 30.26 |
| 7 | New Super Mario Bros. | 29.80 |
| 8 | Wii Play | 28.92 |
| 9 | New Super Mario Bros. Wii | 28.32 |
| 10 | Duck Hunt | 28.31 |

## Verified outlier: Wii Sports

- It sold 82.53 million copies, more than twice as many as the next game.
- It is about 53 standard deviations above the mean.
- The usual upper limit for outliers (third quartile plus 1.5 times the interquartile range) is 1.085 million.
- Its four regional figures add up to its global total, apart from 0.01 of rounding, so the value is not a typing error.

It is a genuine value and was kept, but it can distort averages. Medians are safer for describing a typical game.
