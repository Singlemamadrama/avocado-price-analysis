# Project 01 – Avocado Price Analysis

Analyze avocado prices across different regions using Google BigQuery.

## The question

Which regions had the highest average avocado prices?

## Dataset

- Hass avocado prices, weekly retail scan data from Kaggle ("Avocado Prices", Hass Avocado Board data)
- Jan 2015 – Mar 2018
- 18,249 rows
- Loaded into BigQuery as `avocado_data.avocado_prices`

## The query

See [`avocado_price_analysis.sql`](avocado_price_analysis.sql). In plain words: it splits the table by region, averages the price in each region, counts the records, and keeps the 10 highest.

## Results

See [`results.csv`](results.csv) and the chart below.

| Region | Avg price | Records |
| --- | --- | --- |
| Hartford-Springfield | $1.82 | 338 |
| San Francisco | $1.80 | 338 |
| New York | $1.73 | 338 |
| Philadelphia | $1.63 | 338 |
| Sacramento | $1.62 | 338 |
| Charlotte | $1.61 | 338 |
| Northeast | $1.60 | 338 |
| Raleigh-Greensboro | $1.56 | 338 |
| Albany | $1.56 | 338 |
| Chicago | $1.56 | 338 |

![Top 10 regions by average avocado price](top10_avg_price_by_region.png)

## Insights

- Hartford-Springfield had the priciest avocados on average ($1.82), followed by San Francisco ($1.80) and New York ($1.73). Chicago was the lowest in the top 10 ($1.56).
- Every region has 338 weekly records behind it, so the comparison is fair — the same amount of data for each one.
- The gap from the highest to the 10th is only 26 cents, so prices were close across regions.

## Errors I fixed

1. **Project/table reference not found** — copied the exact table ID from BigQuery.
2. **Unrecognized name `AveragePrices`** — corrected the column name to `AveragePrice`.

## Tools

Google BigQuery (SQL), Google Sheets

## Links

- Results (Google Sheets): https://docs.google.com/spreadsheets/d/1wSIZU-bRM-50pCPFxpKdued-9HBYsuq5InuHmE7loVY/edit
- Full write-up (Google Doc): https://docs.google.com/document/d/1Nc0c_YS9-QuOOGXuCRO_U_XKxgIbGJB6VDJfV5hjPt4/edit
