--My  materialized table is called “external_yellow_tripdata"
--Question1: C
select count(*) from `nytaxi.external_yellow_tripdata`;

--Question2: B
SELECT COUNT(DISTINCT PULocationID) AS unique_pickup_locations
FROM nytaxi.external_yellow_tripdata;

SELECT COUNT(DISTINCT PULocationID) AS unique_pickup_locations
FROM nytaxi.yellow_partitioned_tripdata;

--Question3: C
SELECT PULocationID from nytaxi.external_yellow_tripdata;
SELECT PULocationID, DOLocationID from nytaxi.external_yellow_tripdata;

--Question4: D
SELECT COUNT(*) FROM nytaxi.yellow_partitioned_tripdata
WHERE FARE_AMOUNT = 0;

--Question5: A

--Question6: B
CREATE OR REPLACE TABLE `nytaxi.dp_partitioned_tripdata`
PARTITION BY DATE(tpep_dropoff_datetime)
CLUSTER BY VendorID AS (
  SELECT * FROM `nytaxi.external_yellow_tripdata`
);

SELECT DISTINCT(VendorID)FROM nytaxi.dp_partitioned_tripdata
WHERE DATE(tpep_dropoff_datetime) BETWEEN '2024-03-01'AND '2024-03-15';

SELECT DISTINCT(VendorID)FROM nytaxi.external_yellow_tripdata
WHERE DATE(tpep_dropoff_datetime) BETWEEN '2024-03-01'AND '2024-03-15';

--Question7: A
--Question8: False

