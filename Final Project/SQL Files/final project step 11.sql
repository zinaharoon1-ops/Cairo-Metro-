CREATE DATABASE CairoMetro;
GO
USE CairoMetro;
GO

CREATE TABLE lines (
    line_id    INT         NOT NULL PRIMARY KEY,
    line_name  VARCHAR(20) NOT NULL
);

CREATE TABLE stations (
    station_id      INT           NOT NULL PRIMARY KEY,
    station_ar      NVARCHAR(100) NOT NULL,      -- NVARCHAR for Arabic
    station_en      VARCHAR(100)  NOT NULL,
    is_interchange  BIT           NOT NULL
);

-- a station can belong to more than one line (interchange)
CREATE TABLE station_lines (
    station_line_id  VARCHAR(10) NOT NULL PRIMARY KEY,   -- e.g. L1S01
    station_id       INT         NOT NULL,
    line_id          INT         NOT NULL,
    CONSTRAINT fk_sl_station FOREIGN KEY (station_id) REFERENCES stations(station_id),
    CONSTRAINT fk_sl_line    FOREIGN KEY (line_id)    REFERENCES lines(line_id)
);

CREATE TABLE station_activity (
    activity_id        INT         NOT NULL PRIMARY KEY,
    station_line_id    VARCHAR(10) NOT NULL,
    activity_date      DATE        NOT NULL,
    activity_hour      TINYINT     NOT NULL,
    passenger_entries  INT         NOT NULL,
    passenger_exits    INT         NOT NULL,
    ticket_category    VARCHAR(20) NOT NULL,
    CONSTRAINT fk_sa_sl FOREIGN KEY (station_line_id) REFERENCES station_lines(station_line_id)
);

CREATE TABLE incidents (
    incident_id         INT         NOT NULL PRIMARY KEY,
    activity_id         INT         NOT NULL,
    incident_type       VARCHAR(30) NOT NULL,
    resolution_minutes  INT         NOT NULL,
    CONSTRAINT fk_inc_act FOREIGN KEY (activity_id) REFERENCES station_activity(activity_id)
);

CREATE TABLE trips (
    trip_id         INT         NOT NULL PRIMARY KEY,
    line_id         INT         NOT NULL,
    trip_date       DATE        NOT NULL,
    departure_hour  TINYINT     NOT NULL,
    direction       VARCHAR(10) NOT NULL,
    delay_minutes   FLOAT       NOT NULL,
    CONSTRAINT fk_trip_line FOREIGN KEY (line_id) REFERENCES lines(line_id)
);

CREATE TABLE ticket_prices (
    ticket_category VARCHAR(20)  NOT NULL PRIMARY KEY,
    price_egp       DECIMAL(6,2) NOT NULL
);
INSERT INTO ticket_prices VALUES
    ('Single Ticket', 8.00),
    ('Smart Card',    6.00),
    ('Subscription',  3.00),   
    ('Unknown',       0.00);
GO

Select * From lines
Select * From stations
Select * From station_lines
Select * From station_activity
Select * From incidents
Select * From trips