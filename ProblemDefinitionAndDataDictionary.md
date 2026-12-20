# Problem Definition and Data Dictionary

## Problem Statement
Video game publishers invest heavily in new titles, yet commercial success is difficult to predict and varies widely between regions. A game that sells well in North America may perform poorly in Japan, and strong critic reviews do not always lead to strong sales. Information on games, publishers, review scores and regional sales is often held together in a single flat file, which repeats data, invites inconsistencies and makes analysis difficult.

## Research Questions
- Which genres and platforms sell best in each region?
- Do higher critic or user scores go with higher sales?
- Which publishers have the highest total sales, and in which regions are they strongest?
- How do sales vary by year of release and age rating?

## Data Source
- **Dataset:** [Video Game Sales with Ratings](https://www.kaggle.com/datasets/rush4ratio/video-game-sales-with-ratings) (Kaggle)
- **File:** `Video_Games_Sales_as_at_22_Dec_2016.csv`
- **Origin:** Sales figures from VGChartz; ratings from Metacritic
- **Size:** 16,719 rows and 16 columns
- **Each row represents:** One game on one platform, so a game released on several platforms appears more than once
 
## Data Dictionary
| Column Name | Data Type | Description | Values / Range | Example | Missing |
|---|---|---|---|---|---|
| `Name` | Text | Title of the game | Free text | Wii Sports | 2 (<0.1%) |
| `Platform` | Categorical | Console or system the game runs on | 31 platforms, e.g. Wii, PS2, PC | Wii | 0 |
| `Year_of_Release` | Number (year) | Year the game came out | 1980–2020 | 2006 | 269 (1.6%) |
| `Genre` | Categorical | Type of game | 12 genres, e.g. Action, Sports, Racing | Sports | 2 (<0.1%) |
| `Publisher` | Text | Company that published the game | Free text | Nintendo | 54 (0.3%) |
| `NA_Sales` | Decimal | North America sales, in millions of units | 0–41.36 | 41.36 | 0 |
| `EU_Sales` | Decimal | Europe sales, in millions of units | 0–28.96 | 28.96 | 0 |
| `JP_Sales` | Decimal | Japan sales, in millions of units | 0–10.22 | 3.77 | 0 |
| `Other_Sales` | Decimal | Sales in all other regions, in millions of units | 0–10.57 | 8.45 | 0 |
| `Global_Sales` | Decimal | Worldwide sales, in millions of units (the four regions combined) | 0.01–82.53 | 82.53 | 0 |
| `Critic_Score` | Number | Metacritic's combined critic score, out of 100 | 13–98 | 76 | 8,582 (51.3%) |
| `Critic_Count` | Integer | How many critics the critic score is based on | 3–113 | 51 | 8,582 (51.3%) |
| `User_Score` | Decimal (stored as text) | Metacritic user score, out of 10 | 0–9.7, or `tbd` | 8 | 6,704 (40.1%) |
| `User_Count` | Integer | How many users the user score is based on | 4–10,665 | 322 | 9,129 (54.6%) |
| `Developer` | Text | Company that made the game | Free text | Nintendo | 6,623 (39.6%) |
| `Rating` | Categorical | ESRB age rating | E, E10+, T, M, AO, EC, K-A, RP | E | 6,769 (40.5%) |

### Data Quality Notes
- `User_Score` contains the text `tbd` where a score was not yet available. These values would require replacement. 
- `Critic_Score` is out of 100 while `User_Score` is out of 10. Some level of standardization may be required.
- Close to half the games have no critic score. 
