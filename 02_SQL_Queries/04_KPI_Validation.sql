-- Great Britain Electricity Supply and Demand Analysis (2021-2025)
-- KPI validation
USE GB_Electricity_Performance;
GO
SET NOCOUNT ON;

-- 1. Row counts and timestamp coverage across the four views.
SELECT 'Supply' AS Fact, 87648 AS Expected_Rows, COUNT(*) AS Actual_Rows,
       COUNT(DISTINCT UTC_Timestamp) AS Unique_Timestamps
FROM dbo.vw_Supply_HalfHourly
UNION ALL
SELECT 'Demand',87648,COUNT(*),COUNT(DISTINCT UTC_Timestamp) FROM dbo.vw_Demand_HalfHourly
UNION ALL
SELECT 'Technology',876480,COUNT(*),COUNT(DISTINCT UTC_Timestamp) FROM dbo.vw_Generation_Technology_HalfHourly
UNION ALL
SELECT 'Interconnector',788832,COUNT(*),COUNT(DISTINCT UTC_Timestamp) FROM dbo.vw_Interconnector_HalfHourly;

-- 2. Technology and interconnector counts per half-hour.
SELECT 'Technology' AS Fact, COUNT(*) AS Invalid_Intervals FROM (
    SELECT UTC_Timestamp FROM dbo.vw_Generation_Technology_HalfHourly
    GROUP BY UTC_Timestamp HAVING COUNT(*) <> 10 OR COUNT(DISTINCT Technology) <> 10
) t
UNION ALL
SELECT 'Interconnector', COUNT(*) FROM (
    SELECT UTC_Timestamp FROM dbo.vw_Interconnector_HalfHourly
    GROUP BY UTC_Timestamp HAVING COUNT(*) <> 9 OR COUNT(DISTINCT Interconnector) <> 9
) i;

-- 3. Monthly supply and demand KPIs compared with source data.
;WITH RawSupply AS (
    SELECT DATEFROMPARTS(YEAR(x.Local_Date),MONTH(x.Local_Date),1) AS Month_Start,
           SUM(CAST(g.GENERATION AS float)*0.5) AS Total_MWh,
           SUM((CAST(g.WIND AS float)+g.WIND_EMB+g.SOLAR+g.HYDRO+g.BIOMASS)*0.5) AS Renewable_MWh
    FROM dbo.NESO_Generation g
    CROSS APPLY (VALUES (CAST(g.[DATETIME] AT TIME ZONE 'UTC'
                           AT TIME ZONE 'GMT Standard Time' AS date))) x(Local_Date)
    GROUP BY DATEFROMPARTS(YEAR(x.Local_Date),MONTH(x.Local_Date),1)
), ViewSupply AS (
    SELECT DATEFROMPARTS(YEAR(Generation_Date),MONTH(Generation_Date),1) AS Month_Start,
           SUM(Reported_Generation_MWh) AS Total_MWh, SUM(Renewable_Generation_MWh) AS Renewable_MWh
    FROM dbo.vw_Supply_HalfHourly GROUP BY DATEFROMPARTS(YEAR(Generation_Date),MONTH(Generation_Date),1)
), RawDemand AS (
    SELECT DATEFROMPARTS(YEAR(SETTLEMENT_DATE),MONTH(SETTLEMENT_DATE),1) AS Month_Start,
           SUM(CAST(ND AS float)*0.5) AS Demand_MWh,
           SUM((CAST(TSD AS float)-ND)*0.5) AS Additional_MWh,
           MAX(CAST(ND AS float))/1000.0 AS Peak_GW
    FROM dbo.NESO_Demand GROUP BY DATEFROMPARTS(YEAR(SETTLEMENT_DATE),MONTH(SETTLEMENT_DATE),1)
), ViewDemand AS (
    SELECT DATEFROMPARTS(YEAR(Demand_Date),MONTH(Demand_Date),1) AS Month_Start,
           SUM(National_Demand_MWh) AS Demand_MWh,
           SUM((Transmission_System_Demand_MW-National_Demand_MW)*0.5) AS Additional_MWh,
           MAX(National_Demand_GW) AS Peak_GW
    FROM dbo.vw_Demand_HalfHourly GROUP BY DATEFROMPARTS(YEAR(Demand_Date),MONTH(Demand_Date),1)
)
SELECT 'Supply' AS Check_Type, COUNT(*) AS Months,
       SUM(CASE WHEN r.Month_Start IS NULL OR v.Month_Start IS NULL THEN 1 ELSE 0 END) AS Unmatched_Months,
       MAX(ABS(r.Total_MWh-v.Total_MWh)) AS Max_Energy_Difference_MWh,
       MAX(ABS(r.Renewable_MWh-v.Renewable_MWh)) AS Max_Secondary_Energy_Difference_MWh,
       CAST(NULL AS float) AS Max_Peak_Difference_GW
FROM RawSupply r FULL OUTER JOIN ViewSupply v ON r.Month_Start=v.Month_Start
UNION ALL
SELECT 'Demand',COUNT(*),
       SUM(CASE WHEN r.Month_Start IS NULL OR v.Month_Start IS NULL THEN 1 ELSE 0 END),
       MAX(ABS(r.Demand_MWh-v.Demand_MWh)),MAX(ABS(r.Additional_MWh-v.Additional_MWh)),
       MAX(ABS(r.Peak_GW-v.Peak_GW))
FROM RawDemand r FULL OUTER JOIN ViewDemand v ON r.Month_Start=v.Month_Start;

-- 4. Annual and overall generation KPIs; renewable share is a ratio of energy totals.
SELECT YEAR(Generation_Date) AS [Year],
       SUM(Reported_Generation_MWh)/1000000.0 AS Total_Generation_TWh,
       SUM(Renewable_Generation_MWh)/1000000.0 AS Renewable_Generation_TWh,
       100.0*SUM(Renewable_Generation_MWh)/NULLIF(SUM(Reported_Generation_MWh),0) AS Renewable_Energy_Pct
FROM dbo.vw_Supply_HalfHourly
GROUP BY GROUPING SETS ((YEAR(Generation_Date)),()) ORDER BY [Year];

-- 5. National demand volumes, additional TSD and demand levels.
SELECT YEAR(Demand_Date) AS [Year],
       SUM(National_Demand_MWh)/1000000.0 AS National_Demand_TWh,
       SUM((Transmission_System_Demand_MW-National_Demand_MW)*0.5)/1000000.0 AS Additional_TSD_TWh,
       MIN(National_Demand_GW) AS Minimum_Demand_GW,
       AVG(National_Demand_GW) AS Average_Demand_GW,
       MAX(National_Demand_GW) AS Peak_Demand_GW
FROM dbo.vw_Demand_HalfHourly
GROUP BY GROUPING SETS ((YEAR(Demand_Date)),()) ORDER BY [Year];

-- 6. Annual and overall generation by source, as a share of total generation.
;WITH Technology AS (
    SELECT YEAR(Generation_Date) AS [Year], Technology, Technology_Is_Renewable,
           SUM(Generation_MWh) AS Energy_MWh
    FROM dbo.vw_Generation_Technology_HalfHourly
    GROUP BY GROUPING SETS ((YEAR(Generation_Date),Technology,Technology_Is_Renewable),
                            (Technology,Technology_Is_Renewable))
), Supply AS (
    SELECT YEAR(Generation_Date) AS [Year], SUM(Reported_Generation_MWh) AS Total_MWh
    FROM dbo.vw_Supply_HalfHourly GROUP BY GROUPING SETS ((YEAR(Generation_Date)),())
)
SELECT t.[Year], t.Technology, t.Technology_Is_Renewable, t.Energy_MWh/1000000.0 AS Generation_TWh,
       100.0*t.Energy_MWh/NULLIF(s.Total_MWh,0) AS Source_Share_Pct
FROM Technology t JOIN Supply s ON t.[Year]=s.[Year] OR (t.[Year] IS NULL AND s.[Year] IS NULL)
ORDER BY t.[Year],t.Technology;

-- 7. Renewable, non-renewable and mixed/unclassified generation categories.
;WITH Supply AS (
    SELECT YEAR(Generation_Date) AS [Year], SUM(Reported_Generation_MWh) AS Total_MWh,
           SUM(Renewable_Generation_MWh) AS Renewable_MWh
    FROM dbo.vw_Supply_HalfHourly GROUP BY YEAR(Generation_Date)
), NonRenewable AS (
    SELECT YEAR(Generation_Date) AS [Year], SUM(Generation_MWh) AS NonRenewable_MWh
    FROM dbo.vw_Generation_Technology_HalfHourly
    WHERE Technology IN ('Gas','Coal','Nuclear') GROUP BY YEAR(Generation_Date)
)
SELECT s.[Year], s.Renewable_MWh/1000000.0 AS Renewable_TWh,
       n.NonRenewable_MWh/1000000.0 AS Non_Renewable_TWh,
       (s.Total_MWh-s.Renewable_MWh-n.NonRenewable_MWh)/1000000.0 AS Mixed_Unclassified_TWh,
       100.0*s.Renewable_MWh/NULLIF(s.Total_MWh,0) AS Renewable_Pct,
       100.0*n.NonRenewable_MWh/NULLIF(s.Total_MWh,0) AS Non_Renewable_Pct,
       100.0*(s.Total_MWh-s.Renewable_MWh-n.NonRenewable_MWh)/NULLIF(s.Total_MWh,0) AS Mixed_Unclassified_Pct
FROM Supply s JOIN NonRenewable n ON s.[Year]=n.[Year] ORDER BY s.[Year];

-- 8. Gross imports, exports and net flow by interconnector.
SELECT YEAR([Date]) AS [Year], Interconnector, COUNT(*) AS Periods,
       SUM(1-Has_Reading) AS Missing_Readings,
       SUM(Gross_Imports_MWh)/1000000.0 AS Imports_TWh,
       SUM(Gross_Exports_MWh)/1000000.0 AS Exports_TWh,
       SUM(Net_Imports_MWh)/1000000.0 AS Net_Imports_TWh,
       MAX(ABS(Gross_Imports_MWh-Gross_Exports_MWh-Net_Imports_MWh)) AS Max_Balance_Difference_MWh,
       SUM(CASE WHEN Gross_Imports_MWh < 0 OR Gross_Exports_MWh < 0 THEN 1 ELSE 0 END) AS Invalid_Gross_Rows
FROM dbo.vw_Interconnector_HalfHourly
GROUP BY GROUPING SETS ((YEAR([Date]),Interconnector),(YEAR([Date])),(Interconnector),())
ORDER BY [Year],Interconnector;

-- 9. Average demand level by month and UK local hour.
;WITH LocalDemand AS (
    SELECT CAST(UTC_Timestamp AT TIME ZONE 'UTC' AT TIME ZONE 'GMT Standard Time' AS datetime2) AS Local_Timestamp,
           National_Demand_GW
    FROM dbo.vw_Demand_HalfHourly
)
SELECT MONTH(Local_Timestamp) AS Month_Number, DATEPART(HOUR,Local_Timestamp) AS [Hour],
       AVG(National_Demand_GW) AS Average_Demand_GW, COUNT(National_Demand_GW) AS Observations
FROM LocalDemand GROUP BY MONTH(Local_Timestamp),DATEPART(HOUR,Local_Timestamp)
ORDER BY Month_Number,[Hour];
