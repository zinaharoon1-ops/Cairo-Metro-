USE CairoMetro;
GO
DROP TABLE IF EXISTS stg_trips;
CREATE TABLE stg_trips (trip_id VARCHAR(20), line_id VARCHAR(10), d VARCHAR(20),
    hr VARCHAR(10), direction VARCHAR(20), delay VARCHAR(30));

BULK INSERT stg_trips FROM 'C:\Users\hp\Desktop\Final Project\Trips2.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', ROWTERMINATOR='0x0a', CODEPAGE='65001');

INSERT INTO trips
SELECT CAST(trip_id AS INT), CAST(line_id AS INT), CAST(d AS DATE), CAST(hr AS TINYINT),
       direction, CAST(REPLACE(delay, CHAR(13), '') AS FLOAT)
FROM stg_trips;

DROP TABLE stg_trips;
SELECT COUNT(*) AS trips_n FROM trips;