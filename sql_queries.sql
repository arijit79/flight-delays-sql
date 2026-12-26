-- 01_airline_otp
SELECT airline, COUNT(*) flights, ROUND(AVG(delay_minutes),1) avg_delay, ROUND(100.0*SUM(CASE WHEN delay_minutes<=15 THEN 1 ELSE 0 END)/COUNT(*),1) on_time_pct FROM flights GROUP BY airline ORDER BY on_time_pct DESC;

-- 02_route_delays
SELECT route, COUNT(*) flights, ROUND(AVG(delay_minutes),1) avg_delay FROM flights GROUP BY route ORDER BY avg_delay DESC;

-- 03_evening_effect
SELECT CASE WHEN dep_hour>=18 THEN 'Evening (18-23)' WHEN dep_hour>=12 THEN 'Afternoon (12-17)' ELSE 'Morning (5-11)' END slot, COUNT(*) flights, ROUND(AVG(delay_minutes),1) avg_delay, ROUND(100.0*SUM(CASE WHEN delay_minutes>60 THEN 1 ELSE 0 END)/COUNT(*),1) pct_over_60 FROM flights GROUP BY slot ORDER BY avg_delay DESC;

-- 04_airline_rank
SELECT airline, route, ROUND(AVG(delay_minutes),1) avg_delay, RANK() OVER (PARTITION BY route ORDER BY AVG(delay_minutes)) delay_rank FROM flights GROUP BY airline, route ORDER BY route, delay_rank;

-- 05_cancellations
SELECT airline, COUNT(*) flights, SUM(CASE WHEN cancelled='Yes' THEN 1 ELSE 0 END) cancelled, ROUND(100.0*SUM(CASE WHEN cancelled='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) cancel_pct FROM flights GROUP BY airline ORDER BY cancel_pct DESC;

-- 06_fare_vs_delay
SELECT CASE WHEN fare_inr<4500 THEN 'Budget <4500' WHEN fare_inr<7500 THEN 'Mid 4500-7500' ELSE 'Premium >7500' END fare_band, COUNT(*) flights, ROUND(AVG(delay_minutes),1) avg_delay FROM flights GROUP BY fare_band;