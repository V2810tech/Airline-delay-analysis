CREATE DATABASE airline_delay;
Use airline_delay;

SELECT COUNT(*) FROM flights;
SELECT COUNT(*) FROM airlines;
SELECT COUNT(*) FROM airports;

# Task 1: Count total flights
-- Counts every row in the flights table, cancelled flights included.
SELECT COUNT(*) AS total_flights FROM flights;


# Task 2: Calculate average delay time
-- Average arrival delay in minutes. A negative value means the flight arrived early.
-- Cancelled flights have no delay value, so they are skipped automatically.
SELECT ROUND(AVG(ARRIVAL_DELAY),2) AS avg_arrival_delay FROM flights;


# Task 3: Find delayed flights by airline
-- Counts flights that arrived more than 15 minutes late for each airline.
-- JOIN with airlines table gives the full airline name instead of the 2-letter code.
SELECT a.AIRLINE, COUNT(*) AS delayed_flights FROM flights f JOIN airlines a ON f.AIRLINE = a.IATA_CODE WHERE f.ARRIVAL_DELAY > 15 GROUP BY a.AIRLINE ORDER BY delayed_flights DESC;


# Task 4: Find airport-wise delays
-- Top 10 departure airports by number of delayed flights (more than 15 min late).
-- Note: some airport codes in the data are numbers, and they do not match the airports table.
SELECT p.AIRPORT, COUNT(*) AS delayed_flights FROM flights f JOIN airports p ON f.ORIGIN_AIRPORT = p.IATA_CODE WHERE f.ARRIVAL_DELAY > 15 GROUP BY p.AIRPORT ORDER BY delayed_flights DESC LIMIT 10;


-- Task 5: Calculate cancellation rate
-- CANCELLED is 1 for a cancelled flight and 0 otherwise.
-- Rate = cancelled flights divided by total flights, as a percentage.
SELECT ROUND(SUM(CANCELLED)/COUNT(*)*100,2) AS cancel_rate_pct FROM flights;


# Task 6: Find busiest airports
-- Top 10 departure airports by total number of flights.
SELECT p.AIRPORT, COUNT(*) AS total_flights FROM flights f JOIN airports p ON f.ORIGIN_AIRPORT = p.IATA_CODE GROUP BY p.AIRPORT ORDER BY total_flights DESC LIMIT 10;


# Task 7: Analyze monthly flight trends
-- Number of flights in each month (1 = January, 12 = December).
SELECT MONTH, COUNT(*) AS total_flights FROM flights GROUP BY MONTH ORDER BY MONTH;


# Task 8: Rank airlines by on-time performance
-- On-time = arrival delay of 15 minutes or less.
-- Only flights that actually flew are counted (cancelled flights have no delay value).
-- RANK() gives 1 to the airline with the highest on-time percentage.
SELECT a.AIRLINE,
       COUNT(*) AS operated_flights,
       ROUND(SUM(f.ARRIVAL_DELAY <= 15) / COUNT(*) * 100, 2) AS ontime_pct,
       RANK() OVER (ORDER BY SUM(f.ARRIVAL_DELAY <= 15) / COUNT(*) DESC) AS rank_no
FROM flights f
JOIN airlines a ON f.AIRLINE = a.IATA_CODE
WHERE f.ARRIVAL_DELAY IS NOT NULL
GROUP BY a.AIRLINE
ORDER BY rank_no;


# Task 9: Calculate average departure delay
-- Average number of minutes flights left late (negative means they left early).
SELECT ROUND(AVG(DEPARTURE_DELAY),2) AS avg_departure_delay FROM flights;


# Task 10: Find longest delays
-- The 10 flights with the biggest arrival delay, with airline, route, and month.
SELECT a.AIRLINE, f.ORIGIN_AIRPORT, f.DESTINATION_AIRPORT, f.MONTH, f.ARRIVAL_DELAY
FROM flights f
JOIN airlines a ON f.AIRLINE = a.IATA_CODE
WHERE f.ARRIVAL_DELAY IS NOT NULL
ORDER BY f.ARRIVAL_DELAY DESC
LIMIT 10;

