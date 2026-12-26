# Airline Passenger and Flight Delay Analysis

Which airlines and airports see the most delays, and why? This project answers that using SQL, Python and Power BI.

## Dashboard

![Main dashboard](powerbi/dashboard.png)

![Delay analysis](powerbi/delay_analysis.png)

## Dataset

[2015 Flight Delays and Cancellations (US DOT)](https://www.kaggle.com/datasets/usdot/flight-delays) from Kaggle.
I used a random sample of **300,000 flights** out of about 5.8 million (`random_state=42`).
The `data` folder has the sample, cleaned and lookup CSV files. The full raw file is not included.

## Tools

MySQL, Python (pandas, Matplotlib, Seaborn, ReportLab), Power BI (DAX)

## What I did

1. Loaded the data into MySQL and answered 10 business questions with SQL.
2. Cleaned and explored the data in Python, and created 10 charts.
3. Generated a cleaned CSV, a PDF report and an insights file automatically with Python.
4. Built a Power BI report with 6 KPI cards, a main dashboard and a delay analysis page.

## Key numbers

| KPI | Value |
|---|---|
| Total flights | 300,000 |
| Average arrival delay | 4.5 minutes |
| On-time performance | 82.0% |
| Cancellation rate | 1.53% |
| Busiest airport | ATL (Atlanta) |
| Best airline | Hawaiian Airlines |

## Key findings

- Spirit had the highest share of late flights (28.2%) and Hawaiian the lowest (10.3%).
- June was the worst month (22.8% late) and October the best (12.0%).
- Late aircraft caused 40% of delay minutes. Weather caused only 5%.
- Weather was the top reason for cancellations (53.8%).
- Departure delay and arrival delay move together (correlation 0.95).

## Recommendations

- Focus on on-time departures.
- Add schedule buffer in the peak delay months.
- Improve aircraft turnaround to reduce late-aircraft delays.

## Definitions

- **Late:** arrived more than 15 minutes after schedule.
- **On time:** arrived 15 minutes late or less. Flights with no arrival delay value (cancelled or diverted) are excluded.

## Folders

| Folder | Contents |
|---|---|
| `data` | Sample, cleaned and lookup CSV files |
| `SQL` | SQL queries |
| `notebook` | Data loading and EDA notebooks |
| `charts` | Python charts |
| `reports` | PDF report and business insights |
| `powerbi` | Power BI file and screenshots |
