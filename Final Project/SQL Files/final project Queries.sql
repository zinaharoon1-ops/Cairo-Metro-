
--الركاب حسب الخط 
USE CairoMetro;
SELECT line_name, SUM(passenger_entries) AS total_entries,
       SUM(passenger_exits) AS total_exits
FROM vw_station_activity
GROUP BY line_name
ORDER BY total_entries DESC;

--محطة التبادل مقابل العادية 
SELECT CASE WHEN is_interchange = 1 THEN 'Interchange' ELSE 'Regular' END AS station_type,
       COUNT(DISTINCT station_id) AS stations_count,
       SUM(passenger_entries) AS total_entries,
       AVG(CAST(passenger_entries AS FLOAT)) AS avg_entries_per_record
FROM vw_station_activity
GROUP BY CASE WHEN is_interchange = 1 THEN 'Interchange' ELSE 'Regular' END;

--الركاب حسب الساعة 
SELECT activity_hour, SUM(passenger_entries) AS total_entries
FROM vw_station_activity
GROUP BY activity_hour
ORDER BY activity_hour;

--حصة ساعات الذروة 
SELECT period_type, SUM(passenger_entries) AS total_entries,
       CAST(100.0 * SUM(passenger_entries)
            / (SELECT SUM(passenger_entries) FROM vw_station_activity) AS DECIMAL(5,2)) AS share_pct
FROM vw_station_activity
GROUP BY period_type;

--ترتيب تنازلي لساعات الذروة
SELECT activity_hour, SUM(passenger_entries) AS total_entries
FROM vw_station_activity
GROUP BY activity_hour
ORDER BY total_entries DESC;

--Q6 عدد الركاب حسب الشهر
SELECT YEAR(activity_date) AS yr, MONTH(activity_date) AS mn,
       SUM(passenger_entries) AS total_entries
FROM vw_station_activity
GROUP BY YEAR(activity_date), MONTH(activity_date)
ORDER BY yr, mn;

--Q7الركاب حسب يوم الأسبوع
SELECT DATENAME(WEEKDAY, activity_date) AS day_name,
       SUM(passenger_entries) AS total_entries,
       AVG(CAST(passenger_entries AS FLOAT)) AS avg_entries
FROM vw_station_activity
GROUP BY DATENAME(WEEKDAY, activity_date), DATEPART(WEEKDAY, activity_date)
ORDER BY DATEPART(WEEKDAY, activity_date);

--Q8أنواع التذاكر
SELECT ticket_category, SUM(passenger_entries) AS total_entries,
       CAST(100.0 * SUM(passenger_entries)
            / (SELECT SUM(passenger_entries) FROM vw_station_activity) AS DECIMAL(5,2)) AS share_pct
FROM vw_station_activity
GROUP BY ticket_category
ORDER BY total_entries DESC;

--Q9 افتراضية)الإيراد التقديري لكل خط  
SELECT line_name, SUM(est_revenue_egp) AS est_revenue_egp
FROM vw_station_activity
GROUP BY line_name
ORDER BY est_revenue_egp DESC;

--Q10 التاخير لكل خط
SELECT line_name, COUNT(*) AS trips_count,
       AVG(delay_minutes) AS avg_delay_min, MAX(delay_minutes) AS max_delay_min
FROM vw_trips
GROUP BY line_name
ORDER BY avg_delay_min DESC;