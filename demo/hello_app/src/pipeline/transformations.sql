CREATE OR REFRESH MATERIALIZED VIEW trips_clean (
  CONSTRAINT positive_distance EXPECT (trip_distance > 0) ON VIOLATION DROP ROW,
  CONSTRAINT positive_fare EXPECT (fare_amount > 0) ON VIOLATION DROP ROW,
  CONSTRAINT dropoff_after_pickup EXPECT (tpep_dropoff_datetime > tpep_pickup_datetime) ON VIOLATION DROP ROW
)
AS SELECT * FROM samples.nyctaxi.trips;

CREATE OR REFRESH MATERIALIZED VIEW daily_trips
AS SELECT
  CAST(tpep_pickup_datetime AS DATE) AS pickup_date,
  COUNT(*) AS trips,
  ROUND(AVG(trip_distance), 2) AS avg_distance,
  ROUND(SUM(fare_amount), 2) AS total_fare
FROM trips_clean
GROUP BY ALL;
