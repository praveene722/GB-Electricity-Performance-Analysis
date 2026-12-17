-- Great Britain Electricity Supply and Demand Analysis (2021-2025)
-- Data reconciliation
USE GB_Electricity_Performance;
GO
SET NOCOUNT ON;

-- 1. Generation balance and original renewable calculation.
;WITH Components AS (
    SELECT CAST(GENERATION AS float) AS Total_MW,
           CAST(RENEWABLE AS float) AS Source_Renewable_MW,
           CAST(RENEWABLE_perc AS float) AS Source_Renewable_Pct,
           CAST(WIND AS float) + WIND_EMB + SOLAR + HYDRO AS Wind_Solar_Hydro_MW,
           CAST(BIOMASS AS float) AS Biomass_MW, CAST(STORAGE AS float) AS Storage_MW,
           CAST(GAS AS float) + COAL + NUCLEAR + OTHER + IMPORTS AS Remaining_MW
    FROM dbo.NESO_Generation
)
SELECT COUNT(*) AS Periods,
       MAX(ABS(Total_MW - Wind_Solar_Hydro_MW - Biomass_MW - Storage_MW - Remaining_MW))
           AS Max_Generation_Balance_Difference_MW,
       MAX(ABS(Source_Renewable_MW - Wind_Solar_Hydro_MW - Storage_MW))
           AS Max_Source_Renewable_Difference_MW,
       SUM(CASE WHEN ABS(Source_Renewable_MW - Wind_Solar_Hydro_MW - Storage_MW) > 1
                THEN 1 ELSE 0 END) AS Renewable_Difference_Over_1_MW,
       MAX(ABS(Source_Renewable_Pct - 100.0 * Source_Renewable_MW / NULLIF(Total_MW,0)))
           AS Max_Source_Percentage_Difference_pp,
       SUM(CASE WHEN ABS(Source_Renewable_Pct - 100.0 * Source_Renewable_MW / NULLIF(Total_MW,0)) > 0.06
                THEN 1 ELSE 0 END) AS Percentage_Difference_Over_0_06_pp
FROM Components;

-- 2. Comparison of original and revised renewable shares.
SELECT YEAR(Generation_Date) AS [Year],
       SUM(Reported_Generation_MWh)/1000000.0 AS Total_Generation_TWh,
       SUM(NESO_Reported_Renewable_MWh)/1000000.0 AS Original_Renewable_TWh,
       SUM(Renewable_Generation_MWh)/1000000.0 AS Project_Renewable_TWh,
       SUM(Storage_Output_MWh)/1000000.0 AS Storage_TWh,
       100.0*SUM(NESO_Reported_Renewable_MWh)/NULLIF(SUM(Reported_Generation_MWh),0) AS Original_Renewable_Pct,
       100.0*SUM(Renewable_Generation_MWh)/NULLIF(SUM(Reported_Generation_MWh),0) AS Project_Renewable_Pct
FROM dbo.vw_Supply_HalfHourly
GROUP BY GROUPING SETS ((YEAR(Generation_Date)),())
ORDER BY [Year];

-- 3. Annual ranges for imports, storage and other generation.
SELECT YEAR([DATETIME]) AS UTC_Year,
       MIN(IMPORTS) AS Min_Imports_MW, MAX(IMPORTS) AS Max_Imports_MW,
       MIN(STORAGE) AS Min_Storage_MW, MAX(STORAGE) AS Max_Storage_MW,
       MIN(OTHER) AS Min_Other_MW, MAX(OTHER) AS Max_Other_MW,
       SUM(CASE WHEN STORAGE < 0 THEN 1 ELSE 0 END) AS Negative_Storage_Periods
FROM dbo.NESO_Generation GROUP BY YEAR([DATETIME]) ORDER BY UTC_Year;

-- 4. UTC timestamp alignment between the two datasets.
;WITH G AS (
    SELECT UTC_Timestamp, COUNT(*) AS Records
    FROM dbo.vw_Supply_HalfHourly GROUP BY UTC_Timestamp
), D AS (
    SELECT UTC_Timestamp, COUNT(*) AS Records
    FROM dbo.vw_Demand_HalfHourly GROUP BY UTC_Timestamp
)
SELECT COUNT(*) AS Combined_Keys,
       SUM(CASE WHEN g.Records = 1 AND d.Records = 1 THEN 1 ELSE 0 END) AS Matched_Unique_Keys,
       SUM(CASE WHEN g.Records IS NULL THEN 1 ELSE 0 END) AS Missing_Generation_Keys,
       SUM(CASE WHEN d.Records IS NULL THEN 1 ELSE 0 END) AS Missing_Demand_Keys,
       SUM(CASE WHEN g.Records > 1 OR d.Records > 1 THEN 1 ELSE 0 END) AS Duplicate_Keys
FROM G g FULL OUTER JOIN D d ON g.UTC_Timestamp = d.UTC_Timestamp;

-- 5. Generation and renewable totals reconciled against the technology breakdown.
;WITH Mix AS (
    SELECT UTC_Timestamp, SUM(Generation_MWh) AS Mix_MWh,
           SUM(CASE WHEN Technology_Is_Renewable = 1 THEN Generation_MWh ELSE 0 END) AS Renewable_MWh
    FROM dbo.vw_Generation_Technology_HalfHourly GROUP BY UTC_Timestamp
)
SELECT COUNT(*) AS Matched_Periods,
       MAX(ABS(s.Reported_Generation_MWh - m.Mix_MWh)) AS Max_Mix_Difference_MWh,
       SUM(s.Reported_Generation_MWh - m.Mix_MWh)/1000000.0 AS Signed_Mix_Difference_TWh,
       MAX(ABS(s.Renewable_Generation_MWh - m.Renewable_MWh)) AS Max_Renewable_Difference_MWh
FROM dbo.vw_Supply_HalfHourly s JOIN Mix m ON s.UTC_Timestamp = m.UTC_Timestamp;

-- 6. Comparison of generation imports with gross, net and positive net interconnector flows.
-- Only intervals with complete readings for all nine interconnectors are compared.
;WITH Flows AS (
    SELECT UTC_Timestamp, [Date], COUNT(*) AS Connector_Count, SUM(Has_Reading) AS Readings,
           SUM(Gross_Imports_MWh) AS Gross_MWh, SUM(Net_Imports_MWh) AS Net_MWh
    FROM dbo.vw_Interconnector_HalfHourly GROUP BY UTC_Timestamp,[Date]
), Comparison AS (
    SELECT YEAR(f.[Date]) AS [Year], s.Reported_Imports_MWh,
           f.Gross_MWh, f.Net_MWh,
           CASE WHEN f.Connector_Count = 9 AND f.Readings = 9
                     AND s.Reported_Imports_MWh IS NOT NULL
                THEN s.Reported_Imports_MWh - f.Gross_MWh END AS Gross_Difference_MWh,
           CASE WHEN f.Connector_Count = 9 AND f.Readings = 9
                     AND s.Reported_Imports_MWh IS NOT NULL
                THEN s.Reported_Imports_MWh - f.Net_MWh END AS Net_Difference_MWh,
           CASE WHEN f.Connector_Count = 9 AND f.Readings = 9
                     AND s.Reported_Imports_MWh IS NOT NULL
                THEN s.Reported_Imports_MWh - CASE WHEN f.Net_MWh > 0 THEN f.Net_MWh ELSE 0 END
                END AS Positive_Net_Difference_MWh
    FROM Flows f LEFT JOIN dbo.vw_Supply_HalfHourly s ON f.UTC_Timestamp = s.UTC_Timestamp
)
SELECT [Year], COUNT(*) AS Total_Periods, COUNT(Gross_Difference_MWh) AS Complete_Periods,
       AVG(ABS(Gross_Difference_MWh))*2 AS Mean_Absolute_Gross_Difference_MW,
       MAX(ABS(Gross_Difference_MWh))*2 AS Max_Absolute_Gross_Difference_MW,
       AVG(ABS(Net_Difference_MWh))*2 AS Mean_Absolute_Net_Difference_MW,
       AVG(ABS(Positive_Net_Difference_MWh))*2 AS Mean_Absolute_Positive_Net_Difference_MW,
       SUM(CASE WHEN ABS(Gross_Difference_MWh) > 500 THEN 1 ELSE 0 END) AS Gross_Differences_Over_1000_MW,
       SUM(ABS(Gross_Difference_MWh))/1000000.0 AS Absolute_Gross_Difference_TWh,
       SUM(Gross_Difference_MWh)/1000000.0 AS Signed_Gross_Difference_TWh
FROM Comparison GROUP BY GROUPING SETS (([Year]),()) ORDER BY [Year];
