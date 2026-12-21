USE CairoMetro;
GO
DROP TABLE IF EXISTS stg_inc;
CREATE TABLE stg_inc (activity_id VARCHAR(20), incident_id VARCHAR(20),
    incident_type VARCHAR(30), resolution VARCHAR(20));

BULK INSERT stg_inc FROM 'C:\Users\hp\Desktop\Final Project\Incidents2.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', ROWTERMINATOR='0x0a', CODEPAGE='65001');

INSERT INTO incidents
SELECT CAST(incident_id AS INT), CAST(activity_id AS INT), incident_type,
       CAST(CAST(REPLACE(resolution, CHAR(13), '') AS DECIMAL(18,2)) AS INT)
FROM stg_inc;

DROP TABLE stg_inc;
SELECT COUNT(*) AS incidents_n FROM incidents;