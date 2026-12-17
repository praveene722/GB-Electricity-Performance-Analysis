-- Great Britain Electricity Supply and Demand Analysis (2021-2025)
-- Data modelling
USE GB_Electricity_Performance;
GO

-- 1. Half-hourly supply and renewable generation (MW × 0.5 = MWh).
-- Renewables include wind, solar, hydro and biomass.
CREATE OR ALTER VIEW dbo.vw_Supply_HalfHourly AS
SELECT CAST(g.[DATETIME] AS datetime2(0)) AS UTC_Timestamp,
       CAST(g.[DATETIME] AT TIME ZONE 'UTC' AT TIME ZONE 'GMT Standard Time' AS date) AS Generation_Date,
       CAST(g.GENERATION AS float) AS Reported_Generation_MW,
       CAST(g.GENERATION AS float) * 0.5 AS Reported_Generation_MWh,
       r.Renewable_MW AS Renewable_Generation_MW,
       r.Renewable_MW * 0.5 AS Renewable_Generation_MWh,
       CAST(g.IMPORTS AS float) AS Reported_Imports_MW,
       CAST(g.IMPORTS AS float) * 0.5 AS Reported_Imports_MWh,
       CAST(g.STORAGE AS float) AS Storage_Output_MW,
       CAST(g.STORAGE AS float) * 0.5 AS Storage_Output_MWh,
       CAST(g.GENERATION AS float) AS Total_Supply_MW,
       CAST(g.GENERATION AS float) * 0.5 AS Total_Supply_MWh,
       (CAST(g.GENERATION AS float) - CAST(g.IMPORTS AS float) - CAST(g.STORAGE AS float)) AS Domestic_Generation_MW,
       (CAST(g.GENERATION AS float) - CAST(g.IMPORTS AS float) - CAST(g.STORAGE AS float)) * 0.5 AS Domestic_Generation_MWh,
       (CAST(g.GENERATION AS float) - r.Renewable_MW) * 0.5 AS Other_Or_Unclassified_Supply_MWh,
       CAST(g.RENEWABLE AS float) AS NESO_Reported_Renewable_MW,
       CAST(g.RENEWABLE AS float) * 0.5 AS NESO_Reported_Renewable_MWh
FROM dbo.NESO_Generation g
CROSS APPLY (VALUES (CAST(g.WIND AS float) + CAST(g.WIND_EMB AS float)
    + CAST(g.SOLAR AS float) + CAST(g.HYDRO AS float) + CAST(g.BIOMASS AS float))) r(Renewable_MW);
GO

-- 2. Generation by source. Embedded wind is combined with wind; imports and storage remain separate.
CREATE OR ALTER VIEW dbo.vw_Generation_Technology_HalfHourly AS
SELECT CAST(g.[DATETIME] AS datetime2(0)) AS UTC_Timestamp,
       CAST(g.[DATETIME] AT TIME ZONE 'UTC' AT TIME ZONE 'GMT Standard Time' AS date) AS Generation_Date,
       v.Technology, v.Technology_Is_Renewable, v.Generation_MW,
       v.Generation_MW * 0.5 AS Generation_MWh
FROM dbo.NESO_Generation g
CROSS APPLY (VALUES
    ('Wind',1,CAST(g.WIND AS float) + CAST(g.WIND_EMB AS float)),
    ('Solar',1,CAST(g.SOLAR AS float)), ('Hydro',1,CAST(g.HYDRO AS float)),
    ('Gas',0,CAST(g.GAS AS float)), ('Coal',0,CAST(g.COAL AS float)),
    ('Nuclear',0,CAST(g.NUCLEAR AS float)), ('Biomass',1,CAST(g.BIOMASS AS float)),
    ('Other',0,CAST(g.OTHER AS float)), ('Imports',0,CAST(g.IMPORTS AS float)),
    ('Storage',0,CAST(g.STORAGE AS float))
) v(Technology,Technology_Is_Renewable,Generation_MW);
GO

-- 3. National demand. UTC timestamps are reconstructed from local settlement days and periods.
CREATE OR ALTER VIEW dbo.vw_Demand_HalfHourly AS
SELECT DATEADD(MINUTE,(CAST(d.SETTLEMENT_PERIOD AS int)-1)*30,
           CAST(CAST(CAST(d.SETTLEMENT_DATE AS date) AS datetime2(0))
                AT TIME ZONE 'GMT Standard Time' AT TIME ZONE 'UTC' AS datetime2(0))) AS UTC_Timestamp,
       CAST(d.SETTLEMENT_DATE AS date) AS Demand_Date, d.SETTLEMENT_PERIOD,
       CAST(d.ND AS float) AS National_Demand_MW,
       CAST(d.ND AS float) / 1000.0 AS National_Demand_GW,
       CAST(d.ND AS float) * 0.5 AS National_Demand_MWh,
       CAST(d.TSD AS float) AS Transmission_System_Demand_MW,
       CAST(d.TSD AS float) / 1000.0 AS Transmission_System_Demand_GW
FROM dbo.NESO_Demand d;
GO

-- 4. Interconnector flows. Positive flows are imports, negative flows are exports.
-- Greenlink is excluded due to missing usable flow data; NULL readings remain missing.
CREATE OR ALTER VIEW dbo.vw_Interconnector_HalfHourly AS
SELECT DATEADD(MINUTE,(CAST(d.SETTLEMENT_PERIOD AS int)-1)*30,
           CAST(CAST(CAST(d.SETTLEMENT_DATE AS date) AS datetime2(0))
                AT TIME ZONE 'GMT Standard Time' AT TIME ZONE 'UTC' AS datetime2(0))) AS UTC_Timestamp,
       CAST(d.SETTLEMENT_DATE AS date) AS [Date], d.SETTLEMENT_PERIOD,
       f.Interconnector, CAST(f.Flow_MW AS float) AS Signed_Flow_MW,
       CAST(f.Flow_MW AS float) * 0.5 AS Net_Imports_MWh,
       CASE WHEN f.Flow_MW IS NULL THEN NULL WHEN f.Flow_MW > 0
            THEN CAST(f.Flow_MW AS float) * 0.5 ELSE 0.0 END AS Gross_Imports_MWh,
       CASE WHEN f.Flow_MW IS NULL THEN NULL WHEN f.Flow_MW < 0
            THEN -CAST(f.Flow_MW AS float) * 0.5 ELSE 0.0 END AS Gross_Exports_MWh,
       CASE WHEN f.Flow_MW IS NULL THEN 0 ELSE 1 END AS Has_Reading
FROM dbo.NESO_Demand d
CROSS APPLY (VALUES ('IFA',d.IFA_FLOW),('IFA2',d.IFA2_FLOW),
    ('BRITNED',d.BRITNED_FLOW),('MOYLE',d.MOYLE_FLOW),('EAST_WEST',d.EAST_WEST_FLOW),
    ('NEMO',d.NEMO_FLOW),('NSL',d.NSL_FLOW),('ELECLINK',d.ELECLINK_FLOW),
    ('VIKING',d.VIKING_FLOW)) f(Interconnector,Flow_MW);
GO
