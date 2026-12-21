USE CairoMetro;
GO
DROP TABLE IF EXISTS stg_sa;
CREATE TABLE stg_sa (activity_id VARCHAR(20), station_line_id VARCHAR(20), d VARCHAR(20),
    hr VARCHAR(10), entries VARCHAR(20), exits VARCHAR(20), ticket VARCHAR(30));

BULK INSERT stg_sa FROM 'C:\Users\hp\Desktop\Final Project\Station_Activity2.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', ROWTERMINATOR='0x0a', CODEPAGE='65001');

INSERT INTO station_activity
SELECT CAST(activity_id AS INT), station_line_id, CAST(d AS DATE), CAST(hr AS TINYINT),
       CAST(CAST(entries AS DECIMAL(18,2)) AS INT),
       CAST(CAST(exits AS DECIMAL(18,2)) AS INT),
       REPLACE(ticket, CHAR(13), '')
FROM stg_sa;

DROP TABLE stg_sa;
SELECT COUNT(*) AS station_activity_n FROM station_activity;

USE CairoMetro;
SELECT COUNT(*) AS n FROM station_activity;

USE CairoMetro;
SELECT (SELECT COUNT(*) FROM incidents) AS incidents_n,
       (SELECT COUNT(*) FROM trips) AS trips_n;


USE CairoMetro;
SELECT DISTINCT activity_hour, period_type
FROM vw_station_activity
WHERE activity_hour IN (15, 16)
ORDER BY activity_hour;