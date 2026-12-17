-- Great Britain Electricity Supply and Demand Analysis (2021-2025)
-- Data validation
USE GB_Electricity_Performance;
GO
SET NOCOUNT ON;

-- 1. Import coverage and missing core fields.
SELECT 'Generation' AS Source_Table, COUNT(*) AS Total_Rows,
       COUNT(DISTINCT [DATETIME]) AS Distinct_Timestamps_Or_Dates,
       MIN([DATETIME]) AS First_Record, MAX([DATETIME]) AS Last_Record,
       SUM(CASE WHEN [DATETIME] IS NULL OR GENERATION IS NULL
                 OR RENEWABLE IS NULL OR RENEWABLE_perc IS NULL
                 OR GAS IS NULL OR COAL IS NULL OR NUCLEAR IS NULL
                 OR WIND IS NULL OR WIND_EMB IS NULL OR SOLAR IS NULL
                 OR HYDRO IS NULL OR BIOMASS IS NULL OR OTHER IS NULL
                 OR IMPORTS IS NULL OR STORAGE IS NULL THEN 1 ELSE 0 END) AS Missing_Core_Rows
FROM dbo.NESO_Generation
UNION ALL
SELECT 'Demand', COUNT(*), COUNT(DISTINCT CAST(SETTLEMENT_DATE AS date)),
       MIN(SETTLEMENT_DATE), MAX(SETTLEMENT_DATE),
       SUM(CASE WHEN SETTLEMENT_DATE IS NULL OR SETTLEMENT_PERIOD IS NULL
                 OR ND IS NULL OR TSD IS NULL THEN 1 ELSE 0 END)
FROM dbo.NESO_Demand;

-- 2. Annual coverage, including leap year 2024.
;WITH Years AS (
    SELECT [Year] FROM (VALUES (2021),(2022),(2023),(2024),(2025)) y([Year])
), Generation AS (
    SELECT YEAR([DATETIME]) AS [Year], COUNT(*) AS Periods
    FROM dbo.NESO_Generation GROUP BY YEAR([DATETIME])
), Demand AS (
    SELECT YEAR(SETTLEMENT_DATE) AS [Year], COUNT(*) AS Periods,
           COUNT(DISTINCT CAST(SETTLEMENT_DATE AS date)) AS Days
    FROM dbo.NESO_Demand GROUP BY YEAR(SETTLEMENT_DATE)
)
SELECT y.[Year], e.Days AS Expected_Days, e.Days * 48 AS Expected_Periods,
       COALESCE(g.Periods, 0) AS Generation_Periods,
       COALESCE(d.Periods, 0) AS Demand_Periods,
       COALESCE(d.Days, 0) AS Demand_Days,
       CASE WHEN g.Periods = e.Days * 48 AND d.Periods = e.Days * 48
                 AND d.Days = e.Days THEN 'PASS' ELSE 'FAIL' END AS Status
FROM Years y
CROSS APPLY (VALUES (DATEDIFF(DAY, DATEFROMPARTS(y.[Year],1,1),
                                   DATEFROMPARTS(y.[Year]+1,1,1)))) e(Days)
LEFT JOIN Generation g ON g.[Year] = y.[Year]
LEFT JOIN Demand d ON d.[Year] = y.[Year]
ORDER BY y.[Year];

-- 3. Records outside 2021-2025.
SELECT 'Generation' AS Source_Table, COUNT(*) AS Out_Of_Scope
FROM dbo.NESO_Generation WHERE [DATETIME] < '20210101' OR [DATETIME] >= '20260101'
UNION ALL
SELECT 'Demand', COUNT(*) FROM dbo.NESO_Demand
WHERE SETTLEMENT_DATE < '20210101' OR SETTLEMENT_DATE >= '20260101';

-- 4. Duplicate timestamps and gaps between generation intervals.
;WITH Sequence AS (
    SELECT [DATETIME], LAG([DATETIME]) OVER (ORDER BY [DATETIME]) AS Previous_UTC
    FROM dbo.NESO_Generation
)
SELECT COUNT(*) AS Invalid_Intervals
FROM Sequence
WHERE [DATETIME] IS NULL
   OR (Previous_UTC IS NOT NULL AND [DATETIME] <> DATEADD(MINUTE,30,Previous_UTC));

-- 5. Settlement period checks, accounting for 46/50-period clock change days.
;WITH Calendar AS (
    SELECT CAST('20210101' AS date) AS Settlement_Date
    UNION ALL SELECT DATEADD(DAY,1,Settlement_Date)
    FROM Calendar WHERE Settlement_Date < '20251231'
), Expected AS (
    SELECT Settlement_Date,
           DATEDIFF(MINUTE,
               CAST(CAST(Settlement_Date AS datetime2) AT TIME ZONE 'GMT Standard Time'
                    AT TIME ZONE 'UTC' AS datetime2),
               CAST(CAST(DATEADD(DAY,1,Settlement_Date) AS datetime2)
                    AT TIME ZONE 'GMT Standard Time' AT TIME ZONE 'UTC' AS datetime2)
           ) / 30 AS Expected_Periods
    FROM Calendar
), Actual AS (
    SELECT CAST(SETTLEMENT_DATE AS date) AS Settlement_Date,
           COUNT(*) AS Periods, COUNT(DISTINCT SETTLEMENT_PERIOD) AS Unique_Periods,
           MIN(SETTLEMENT_PERIOD) AS First_Period, MAX(SETTLEMENT_PERIOD) AS Last_Period
    FROM dbo.NESO_Demand GROUP BY CAST(SETTLEMENT_DATE AS date)
)
SELECT e.Expected_Periods, COUNT(*) AS Days,
       SUM(COALESCE(a.Periods,0)) AS Actual_Periods,
       SUM(e.Expected_Periods) AS Expected_Total_Periods,
       SUM(CASE WHEN a.Periods = e.Expected_Periods
                 AND a.Unique_Periods = e.Expected_Periods AND a.First_Period = 1
                 AND a.Last_Period = e.Expected_Periods THEN 0 ELSE 1 END) AS Failed_Days
FROM Expected e LEFT JOIN Actual a ON a.Settlement_Date = e.Settlement_Date
GROUP BY e.Expected_Periods ORDER BY e.Expected_Periods
OPTION (MAXRECURSION 0);

-- 6. Interconnector coverage. Greenlink has zero flows in 2021-22 and missing readings in 2023-25.
SELECT YEAR(d.SETTLEMENT_DATE) AS [Year], f.Interconnector,
       COUNT(*) AS Total_Periods, COUNT(*) - COUNT(f.Flow_MW) AS Missing_Readings,
       SUM(CASE WHEN f.Flow_MW = 0 THEN 1 ELSE 0 END) AS Zero_Flow_Readings,
       SUM(CASE WHEN f.Flow_MW <> 0 THEN 1 ELSE 0 END) AS Nonzero_Flow_Readings
FROM dbo.NESO_Demand d
CROSS APPLY (VALUES ('IFA',d.IFA_FLOW),('IFA2',d.IFA2_FLOW),
    ('BRITNED',d.BRITNED_FLOW),('MOYLE',d.MOYLE_FLOW),('EAST_WEST',d.EAST_WEST_FLOW),
    ('NEMO',d.NEMO_FLOW),('NSL',d.NSL_FLOW),('ELECLINK',d.ELECLINK_FLOW),
    ('VIKING',d.VIKING_FLOW),('GREENLINK',d.GREENLINK_FLOW)) f(Interconnector,Flow_MW)
GROUP BY YEAR(d.SETTLEMENT_DATE), f.Interconnector
ORDER BY f.Interconnector, [Year];
