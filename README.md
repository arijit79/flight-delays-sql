# Flight Delays Analysis — Indian Airlines (SQL)

![Dashboard](dashboard.png)

**Business problem:** A travel platform wants to know which airlines and routes run late, when delays spike, and whether paying more buys punctuality.

By Arijit Majumder — MBA Data Analytics (EIILM Kolkata), fresher Data Analyst. Learning portfolio project.

## Key insights at a glance

| Metric | Value | What it means for the business |
|---|---|---|
| Flights analysed | 8,000 | Six months across 5 airlines, 8 routes |
| Average delay | 21.6 minutes | Typical lateness a passenger feels |
| On-time performance | 51.0% (≤15 min) | Only about half of flights are on time |
| Best airline | Akasa Air (53.1% on-time) | Most reliable choice in the sample |
| Weakest airline | Air India (50.3% on-time) | Needs schedule padding or ops review |
| Worst route | DEL-BLR (24.3 min avg) | Congested corridor effect |
| Evening vs morning delay | 40.4 vs 13.6 min | Delays accumulate through the day |
| Cancellation rate | 1.6% | Low, but concentrated risk for passengers |

## How I built this — step by step

1. Framed questions: airline OTP, route delays, time-of-day effect, cancellations, fare vs delay.
2. Built an 8,000-row flights dataset modelled on Kaggle flight-delay structures, clearly labelled synthetic.
3. Loaded into a database table `flights` and validated row counts and delay ranges.
4. Wrote 6 SQL queries: airline OTP, route delays, departure-slot effect, RANK() window function per route, cancellations, fare-band analysis.
5. Executed every query and saved result CSVs in `results/` so findings are reproducible.
6. Designed the dashboard: OTP by airline, delay by route, slot effect, airline share.
7. Cross-checked headline numbers between SQL results and the raw CSV.

## Detailed findings and recommendations

### 1. Evening flights average 40.4 min delay vs 13.6 in the morning

Delays cascade through the day as aircraft rotations slip. Recommendation: travellers should prefer morning departures for time-critical trips; airlines should add buffer to evening rotations.

### 2. Only 51.0% of flights arrive within 15 minutes

Recommendation: platforms should show historical OTP next to fare so users can trade price vs reliability knowingly.

### 3. Akasa Air leads OTP at 53.1%

Recommendation: benchmark its turnaround process; small OTP gaps compound into loyalty.

### 4. DEL-BLR is the most delayed route (24.3 min)

Recommendation: slot coordination and schedule padding on this corridor.

### 5. Cancellations are 1.6% overall

Recommendation: proactive rebooking alerts matter more than refunds for passenger trust.

### 6. Fare band vs delay is weak

Paying premium does not guarantee punctuality. Recommendation: sell flexibility (free change) rather than implying speed.

### 7. RANK() per route shows best airline per corridor

Recommendation: route-level recommendations beat generic airline rankings for booking pages.

## Files in this repo

| File | Purpose |
|---|---|
| `sql_queries.sql` | 6 analysis queries incl. RANK() window function |
| `flights.db` | Database with flights table |
| `results/` | Query result CSVs |
| `dashboard.png` | Dashboard screenshot |
| `data/flights.csv` | Flight data (8,000 rows) |
| `README.md` | This file |

## How to reproduce / run

Run the queries in `sql_queries.sql` against `flights.db` (SQLite) or load `data/flights.csv` into MySQL and run the same SQL — syntax is MySQL-compatible.

## Skills demonstrated

- SQL aggregation and CASE logic
- Window functions (RANK)
- Travel domain analysis
- Reproducible result files

## What I learned

The departure-slot query told the whole story in one result set. Good SQL is mostly asking the question in the right grouping.

## Limitations and next steps

Synthetic data; weather and ATC causes not included. Next steps: add delay-reason codes and aircraft rotation IDs to trace cascade delays.

## 60-second interview explanation

"I analysed 8,000 flights with SQL. On-time performance was 51%, and evening flights averaged 40 minutes delay versus 14 in the morning — delays cascade through the day. I used a RANK window function to find the best airline per route and saved every query result for reproducibility."

## LinkedIn post draft

8,000 flights. Evening departures average 40.4 minutes late. Morning flights? Just 13.6.

SQL analysis of airline OTP, worst routes and the delay cascade.

Do you check on-time stats before booking, or only price?

#DataAnalyst #SQL #TravelAnalytics

## Methodology notes

- Every number in this README was computed directly from the CSV included in this repo; nothing is copied from articles or guessed.
- Data is clearly-labelled realistic synthetic data modelled on Kaggle dataset structures, because real company data is not public. The analysis workflow is identical to working on the real thing.
- Cleaning checks performed: row-count reconciliation, null scan, duplicate ID check, range checks on numeric fields, and category consistency checks.
- Charts were designed for a recruiter scanning in 10 seconds: KPI strip on top, four panels, one colour theme, value labels on bars.
- Recommendations are written the way I would present them to a manager: finding first, number second, action third.
- If this were production data, the next step would be automating refresh and adding row-level security / access control where relevant.
