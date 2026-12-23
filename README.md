# Great Britain Electricity Supply and Demand Analysis (2021–2025)

## Contents

- [Project Background](#project-background)
  - [Business Objectives](#business-objectives)
- [North Star Metrics](#north-star-metrics)
- [Executive Summary](#executive-summary)
- [Dataset Structure and ERD](#dataset-structure-and-erd)
- [Insights Deep-Dive](#insights-deep-dive)
  - [Electricity Supply and Demand Trends](#1-electricity-supply-and-demand-trends)
  - [Electricity Generation Mix](#2-electricity-generation-mix)
  - [Renewable Electricity Performance](#3-renewable-electricity-performance)
  - [Electricity Supply and Interconnector Flows](#4-electricity-supply-and-interconnector-flows)
  - [Seasonal and Hourly Demand Patterns](#5-seasonal-and-hourly-demand-patterns)
- [Recommendations](#recommendations)
  - [Domestic Generation and Supply Dependencies](#1-distinguish-domestic-generation-performance-from-overall-supply-growth)
  - [Renewable Diversification](#2-evaluate-solar-expansion-as-a-complement-to-wind-generation)
  - [Peak Demand and Capacity Planning](#3-investigate-persistent-peak-demand-before-revising-capacity-requirements)
  - [Generation Source Performance](#4-investigate-the-contrasting-performance-of-gas-nuclear-and-biomass-generation)
  - [Interconnector Exposure and Flow Patterns](#5-assess-exposure-to-major-interconnectors-and-changing-flow-patterns)
  - [Seasonal Operational Planning](#6-introduce-season-specific-operational-planning-windows)
- [Clarifying Questions, Assumptions and Caveats](#clarifying-questions-assumptions-and-caveats)
  - [Questions for Stakeholders Prior to Further Analysis](#questions-for-stakeholders-prior-to-further-analysis)
  - [Assumptions and Caveats](#assumptions-and-caveats)

## Project Background

This analysis uses NESO half-hourly [generation mix](https://www.neso.energy/data-portal/historic-generation-mix) and [demand data](https://www.neso.energy/data-portal/historic-demand-data) (2021–2025) to help the Executive Team and stakeholders in strategy, sustainability and operations assess Great Britain's electricity supply, generation mix and demand.

### Business Objectives

- **Sector performance:** Benchmark generation, renewable electricity and national demand.
- **Energy transition:** Evaluate changes in generation technologies and categories.
- **Cross-border flows:** Assess imports, exports and interconnector dependencies.
- **System planning:** Identify seasonal demand, peak requirements and supply variability.
- **Strategic opportunities and risks:** Identify technology concentration and infrastructure planning priorities.

### Project Resources

- Download and view the interactive dashboard: [Power BI dashboard](03_Dashboard/GB_Electricity_Dashboard.pbix).
- See the raw data, data preparation and clean data: [Data files](01_Data/).
- See the SQL queries used for data validation, modelling, reconciliation and KPI checks: [Data validation](02_SQL_Queries/01_Data_Validation.sql), [Data modelling](02_SQL_Queries/02_Data_Modelling.sql), [Data reconciliation](02_SQL_Queries/03_Data_Reconciliation.sql), [KPI validation](02_SQL_Queries/04_KPI_Validation.sql).
- See the workbook with calculations and tables supporting the findings: [Supporting analysis](04_Supporting_Analysis/GB_Electricity_Supporting_Analysis.xlsx).
- See the project methodology, data quality checks, key insights and recommendations: [Project Documentation](05_Documentation/GB_Electricity_Project_Documentation.xlsx).

## North Star Metrics


- **Generation (TWh):** Electricity across the generation mix, including imports and storage output.
- **Renewable Electricity (TWh):** Electricity generated from renewable sources such as wind, solar, hydro and biomass.
- **National Demand (TWh):** Electricity demand on Great Britain's transmission system; excluding power station consumption, pumped-storage pumping and interconnector exports (additional transmission demand).

## Executive Summary

Between 2021 and 2025, Great Britain recorded 1,419.42 TWh of total generation, of which 561.04 TWh (39.53%) came from renewable sources. National electricity demand totalled 1,169.78 TWh over the same period. Total generation went through modest growth (2021–2022), contraction (2022–2023) and recovery to just below its 2022 peak (2023–2025). National demand contracted (2021–2023) before stabilising (2023–2025). Across the period, the generation mix shifted towards renewables and imports, while evening demand peaks persisted. These trends highlight changing supply dependencies and the continued importance of system flexibility.

### Key Findings

- **Domestic generation weakened:** Total generation rose by 1.53%; domestic generation declined by 3.86% and imports in the mix rose by 49.88%.
- **Renewables reshaped the mix:** Renewable output rose by 32.82%; share grew from 33.78% to 44.19%. Renewables surpassed conventional generation in 2024 as wind overtook gas.
- **Concentrated growth:** Wind and solar drove 96.69% of renewable growth; solar offset about 40% of the seasonal wind reduction in energy terms.
- **National demand contracted and stabilised:** Annual national demand declined by 7.72% between 2021 and 2025, from 248.30 to 229.14 TWh. Demand remained close to its 2023 low, indicating stabilisation rather than a sustained recovery.
- **Import concentration:** IFA and NSL accounted for 58.55% of aggregate net imports; 2022 was the only net-exporting year.
- **Peaks persisted:** Average demand level declined by 7.71%, but peak demand level declined by just 1.10%; the annual demand level range widened by 9.95%.

### Key Recommendations

- **Domestic generation — Executive Team and Strategy Manager:** Track domestic output and import contribution quarterly, and test reduced-import scenarios to assess replacement energy and supply adequacy.
- **Renewable diversification — Sustainability Manager and Strategy Manager:** Assess how additional solar could complement lower summer wind output using half-hourly generation and demand profiles. Track renewable volumes alongside percentage shares.
- **Capacity planning — System Planning Team:** Retain the historical 46.43 GW peak as a stress-test benchmark and assess flexible generation, storage and demand-side response before revising capacity requirements.
- **Generation portfolio — Asset Manager and Operations Manager:** Investigate gas and nuclear declines and biomass variability using plant availability, outages and operating records to distinguish structural changes from temporary fluctuations.
- **Interconnector resilience — System Planning Team and Interconnector Operations Team:** Test individual and simultaneous IFA/NSL outages during winter evening peaks, using actual available import capacity to estimate replacement supply needs.
- **Operational planning — System Operations Team and Demand Forecasting Team:** Align monitoring with seasonal evening peak windows, investigate winter morning ramping and prepare for exceptional daytime demand troughs.

## Dataset Structure and ERD

The NESO datasets were prepared in Power Query, producing two cleaned CSVs with 87,648 half-hourly observations each (2021–2025). These were imported into SQL Server, where four analytical views were created and connected to a shared date dimension in Power BI through one-to-many relationships.

<p align="center"><a href="assets/erd.png"><img src="assets/erd.png" alt="End-to-end data lineage and Power BI entity relationship diagram" width="780"></a></p>

## Insights Deep-Dive

_Changes use unrounded workbook values. Figures are rounded; pp denotes percentage points. The linked supporting analysis contains the underlying data and calculations._

### 1. Electricity Supply and Demand Trends

<p align="center"><a href="assets/kpi_summary.png"><img src="assets/kpi_summary.png" alt="Generation, renewable electricity and national demand KPIs" width="1200"></a></p>

<table width="100%">
<tr>
<td width="60%" valign="top">

<p><strong>Annual Electricity Performance (2021–2025)</strong></p>
<a href="assets/tables/annual-electricity-performance-2021-2025.png"><img src="assets/tables/annual-electricity-performance-2021-2025.png" width="453" alt="Annual Electricity Performance (2021–2025). Year | Generation (TWh) | Renewable (TWh) | Demand (TWh) | Renewable (%); 2021 | 284.87 | 96.22 | 248.30 | 33.78%; 2022 | 289.78 | 108.79 | 233.21 | 37.54%; 2023 | 274.60 | 109.11 | 228.21 | 39.73%; 2024 | 280.94 | 119.12 | 230.90 | 42.40%; 2025 | 289.23 | 127.81 | 229.14 | 44.19%; Overall change | +1.53% | +32.82% | −7.72% | +10.41 pp"></a>

</td>
<td width="40%" valign="top">

<p>Monthly generation and national demand averaged 23.66 and 19.50 TWh respectively. Half-hourly demand levels averaged 26.69 GW, ranging from a minimum of 12.80 GW to a peak of 46.43 GW. Renewable growth contrasted with relatively stable generation and lower annual demand.</p>
</td>
</tr>
</table>

#### Generation — Recovery conceals declining domestic production

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/total_generation.png"><img src="assets/total_generation.png" alt="Monthly total electricity generation" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Contraction and recovery:</strong> Generation declined by 5.24% to 274.60 TWh in 2023, then recovered by 5.33% to 289.23 TWh in 2025, just below its 2022 peak.</li>
<li><strong>Seasonality and extremes:</strong> January averaged 27.51 TWh, 29.18% above June (21.30 TWh).</li>
</ul>

</td>
</tr>
</table>

Monthly output ranged from 20.23 TWh (June 2023) to 28.46 TWh (January 2025).

<table width="100%">
<tr>
<td width="46%" valign="top">

<p><strong>Domestic vs Total Generation</strong></p>
<a href="assets/tables/domestic-vs-total-generation.png"><img src="assets/tables/domestic-vs-total-generation.png" width="337" alt="Domestic vs Total Generation. Metric | 2021 (TWh) | 2025 (TWh) | Change; Total generation | 284.87 | 289.23 | +1.53%; Domestic generation | 253.72 | 243.93 | −3.86%; Electricity imports | 29.35 | 43.99 | +49.88%; Storage output | 1.80 | 1.31 | −27.37%"></a>

</td>
<td width="54%" valign="top">

<ul>
<li><strong>Domestic decline:</strong> Despite 1.53% total growth, domestic generation declined by 3.86% and imports rose by 49.88%. Domestic share fell from 89.06% to 84.34%, so the Executive Team should distinguish supply recovery from domestic production.</li>
</ul>

</td>
</tr>
</table>

#### Renewable Electricity — Sustained growth transforms the generation mix

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/renewable_generation.png"><img src="assets/renewable_generation.png" alt="Monthly renewable electricity generation" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Sustained expansion:</strong> Renewable output rose every year, increasing by 32.82% from 96.22 to 127.81 TWh; its share increased by 10.41 pp from 33.78% to 44.19%, despite limited total generation growth.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Uneven growth:</strong> Renewables grew by only 0.29% in 2023, yet their share rose by 2.19 pp as total generation declined by 5.24%. The Sustainability Manager should track volumes alongside shares.</li>
</ul>

<ul>
<li><strong>Seasonality and extremes:</strong> December averaged 11.37 TWh, 45.37% above July (7.82 TWh). Monthly output ranged from 5.87 TWh (July 2021) to 13.05 TWh (December 2025).</li>
</ul>


#### National Demand — Contraction followed by stabilisation

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/national_demand.png"><img src="assets/national_demand.png" alt="Monthly national electricity demand" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Contraction and stabilisation:</strong> Demand declined by 8.09% from 248.30 TWh in 2021 to 228.21 TWh in 2023. By 2025, it remained 7.72% below 2021 and just 0.41% above 2023, indicating stabilisation rather than sustained recovery.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Seasonality and extremes:</strong> January averaged 24.16 TWh, 46.89% above June (16.45 TWh). Monthly demand ranged from 15.73 TWh (June 2025) to 25.13 TWh (January 2021).</li>
</ul>

<table width="100%">
<tr>
<td width="52%" valign="top">

<p><strong>Annual National Demand and Peak Demand</strong></p>
<a href="assets/tables/annual-national-demand-and-peak-demand.png"><img src="assets/tables/annual-national-demand-and-peak-demand.png" width="389" alt="Annual National Demand and Peak Demand. Year | Demand (TWh) | YoY Change | Peak Demand (GW); 2021 | 248.30 | — | 46.43; 2022 | 233.21 | −6.08% | 46.15; 2023 | 228.21 | −2.14% | 44.11; 2024 | 230.90 | +1.18% | 45.20; 2025 | 229.14 | −0.76% | 45.92; Overall change | −7.72% | — | −1.10%"></a>

</td>
<td width="48%" valign="top">

<ul>
<li><strong>Persistent peaks:</strong> Peak demand level declined by just 1.10% (46.43 to 45.92 GW), despite a 7.72% decline in annual national demand (TWh). The System Planning Team should not equate lower annual consumption with lower peak capacity needs.</li>
</ul>

</td>
</tr>
</table>

### 2. Electricity Generation Mix


#### Annual Electricity Mix by Source — Wind overtakes gas as the leading source

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/generation_mix_by_source.png"><img src="assets/generation_mix_by_source.png" alt="Annual electricity mix by source" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Leading sources:</strong> Gas (32.07%), wind (27.25%) and nuclear (14.02%) supplied 73.34% of the five-year generation.</li>
<li><strong>Gas decline:</strong> Gas fell from 111.25 TWh in 2022 to 72.62 TWh in 2024. Despite a 6.46% recovery in 2025, output remained 27.94% below 2021 and share fell from 37.66% to 26.73%.</li>
</ul>

</td>
</tr>
</table>

<table width="100%">
<tr>
<td width="46%" valign="top">

<p><strong>Generation Source Performance (2021–2025)</strong></p>
<a href="assets/tables/generation-source-performance-2021-2025.png"><img src="assets/tables/generation-source-performance-2021-2025.png" width="337" alt="Generation Source Performance (2021–2025). Source | 2021 (TWh) | 2025 (TWh) | Change (TWh) | Change (%); Gas | 107.27 | 77.31 | −29.97 | −27.94%; Wind | 62.17 | 85.85 | +23.67 | +38.07%; Nuclear | 43.42 | 34.15 | −9.26 | −21.34%; Imports | 29.35 | 43.99 | +14.64 | +49.88%; Biomass | 19.02 | 19.93 | +0.92 | +4.81%; Solar | 11.79 | 18.66 | +6.87 | +58.25%; Coal | 4.97 | 0.00 | −4.97 | −100.00%; Hydro | 3.24 | 3.37 | +0.13 | +3.98%; Storage | 1.80 | 1.31 | −0.49 | −27.37%; Other | 1.83 | 4.67 | +2.84 | +154.75%; Total | 284.87 | 289.23 | +4.36 | +1.53%"></a>

</td>
<td width="54%" valign="top">

<ul>
<li><strong>Wind overtakes gas:</strong> Wind grew every year, increasing by 38.07% from 62.17 to 85.85 TWh, overtaking gas in 2024 and reaching 29.68% of generation in 2025.</li>
<li><strong>Declining nuclear and coal generation:</strong> Nuclear output declined by 21.34%; coal fell from 4.97 TWh to effectively zero after Britain’s last coal-fired station, Ratcliffe-on-Soar, <a href="https://www.neso.energy/news/britains-electricity-explained-2024-review">closed on 30 September 2024</a>. Their combined share fell from 16.99% to 11.81%.</li>
<li><strong>Import growth:</strong> Imports rose by 49.88% and their share increased from 10.30% to 15.21%, overtaking nuclear in 2024.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Solar growth:</strong> Solar grew fastest, by 58.25%, but wind contributed the largest absolute increase. The Asset Manager should consider growth rates alongside volumes.</li>
</ul>

_Coal rounds to 0.00 TWh in 2025 (−100.00%); the residual 123 MWh does not establish continued coal-fired operation. [NESO’s 2025 review](https://www.neso.energy/news/britains-energy-explained-2025-review) describes 2025 as the first full calendar year without coal generation._

Renewable and import growth largely offset conventional declines, limiting total growth to 4.36 TWh.

#### Annual Electricity Mix by Generation Category — Renewables surpass conventional generation

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/generation_mix_by_category.png"><img src="assets/generation_mix_by_category.png" alt="Annual electricity mix by generation category" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Conventional share:</strong> Gas, coal and nuclear fell from 54.64% to 38.54% of generation (−16.11 pp).</li>
<li><strong>Renewable transition:</strong> Renewables overtook conventional generation in 2024 (42.40% vs 40.06%); the 2025 gap reached 5.65 pp.</li>
</ul>

</td>
</tr>
</table>

- **Conventional decline:** Non-renewables declined by 44.20 TWh (−28.40%), with gas accounting for 67.79% of the decline.

<table width="100%">
<tr>
<td width="50%" valign="top">

<p><strong>Annual Generation Category Contribution (%)</strong></p>
<a href="assets/tables/annual-generation-category-contribution.png"><img src="assets/tables/annual-generation-category-contribution.png" width="390" alt="Annual Generation Category Contribution (%). Year | Renewable | Non-Renewable | Mixed/Unclassified; 2021 | 33.78% | 54.64% | 11.58%; 2022 | 37.54% | 55.30% | 7.16%; 2023 | 39.73% | 46.53% | 13.74%; 2024 | 42.40% | 40.06% | 17.53%; 2025 | 44.19% | 38.54% | 17.27%; Change (pp) | +10.41 | −16.11 | +5.70"></a>

</td>
<td width="50%" valign="top">

<p><strong>Generation Category Performance (2021–2025)</strong></p>
<a href="assets/tables/generation-category-performance-2021-2025.png"><img src="assets/tables/generation-category-performance-2021-2025.png" width="390" alt="Generation Category Performance (2021–2025). Category | 2021 (TWh) | 2025 (TWh) | Change (TWh) | Change (%); Renewable | 96.22 | 127.81 | +31.58 | +32.82%; Non-Renewable | 155.66 | 111.46 | −44.20 | −28.40%; Mixed/Unclassified | 32.98 | 49.96 | +16.98 | +51.48%; Total | 284.87 | 289.23 | +4.36 | +1.53%"></a>

</td>
</tr>
</table>

<ul>
<li><strong>Partial offset:</strong> Renewable growth of 31.58 TWh offset 71.45% of the conventional decline in annual energy terms; mixed/unclassified growth offset the remainder.</li>
<li><strong>Mixed/unclassified growth:</strong> This category grew from 32.98 to 49.96 TWh (11.58% to 17.27% of generation). Import growth represented about 86% of its net increase.</li>
</ul>

The System Planning Team should assess generation diversity and flexibility, since annual volumes cannot establish dependable peak capacity.

### 3. Renewable Electricity Performance

#### Renewable Electricity Generation by Source — Growth remains concentrated in wind and solar

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/renewable_generation_by_source.png"><img src="assets/renewable_generation_by_source.png" alt="Renewable electricity generation by source" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Concentration:</strong> Wind supplied 68.95% of renewables, followed by biomass (15.35%), solar (12.72%) and hydro (2.99%). Wind and solar supplied 81.67% combined.</li>
<li><strong>Wind-led expansion:</strong> Wind contributed 23.67 TWh (74.95%) of net renewable growth.</li>
</ul>

</td>
</tr>
</table>

Wind’s renewable share peaked at 72.36% in 2023 before falling to 67.17% in 2025, as other renewable sources gained ground collectively.

<table width="100%">
<tr>
<td width="62%" valign="top">

<p><strong>Contribution to Renewable Electricity Growth (2021–2025)</strong></p>
<a href="assets/tables/contribution-to-renewable-electricity-growth-2021-2025.png"><img src="assets/tables/contribution-to-renewable-electricity-growth-2021-2025.png" width="470" alt="Contribution to Renewable Electricity Growth (2021–2025). Source | Total (TWh) | Renewable share (%) | Growth (TWh) | Growth (%) | Growth share (%); Wind | 386.84 | 68.95% | +23.67 | +38.07% | 74.95%; Solar | 71.34 | 12.72% | +6.87 | +58.25% | 21.75%; Biomass | 86.10 | 15.35% | +0.92 | +4.81% | 2.90%; Hydro | 16.76 | 2.99% | +0.13 | +3.98% | 0.41%; Total | 561.04 | 100.00% | +31.58 | +32.82% | 100.00%"></a>

</td>
<td width="38%" valign="top">

<ul>
<li><strong>Solar acceleration:</strong> Solar grew by 58.25%, with about two-thirds of the increase occurring in 2024–2025. Its renewable share rose from 12.26% to 14.60%.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Biomass variability:</strong> Biomass declined by 29.76% in 2021–2023, then recovered by 49.22% to 19.93 TWh in 2025. Its renewable share nevertheless fell from 19.76% to 15.60%.</li>
<li><strong>Hydro:</strong> Hydro remained the smallest renewable source. Output grew by 3.98%, but share fell from 3.36% to 2.63% as renewables expanded faster overall.</li>
</ul>

Wind and solar drove 96.69% of renewable growth, highlighting concentration for the Sustainability Manager and Asset Manager.

#### Seasonal Renewable Generation — Solar partially offsets lower summer wind output

<table width="100%">
<tr>
<td width="44%" valign="top">

<p><strong>Average Monthly Renewable Generation by Season (2021–2025)</strong></p>
<a href="assets/tables/average-monthly-renewable-generation-by-season-2021-2025.png"><img src="assets/tables/average-monthly-renewable-generation-by-season-2021-2025.png" width="317" alt="Average Monthly Renewable Generation by Season (2021–2025). Source | Winter (TWh) | Spring (TWh) | Summer (TWh) | Autumn (TWh); Wind | 8.36 | 5.68 | 4.68 | 7.08; Solar | 0.42 | 1.60 | 1.88 | 0.86; Biomass | 1.57 | 1.34 | 1.34 | 1.49; Hydro | 0.40 | 0.24 | 0.17 | 0.31; Total | 10.75 | 8.86 | 8.06 | 9.73"></a>

</td>
<td width="56%" valign="top">

<ul>
<li><strong>Wind:</strong> Winter averaged 8.36 TWh/month, 78.61% above summer (4.68 TWh); December and July averaged 9.08 and 4.31 TWh.</li>
<li><strong>Solar:</strong> Summer averaged 1.88 TWh/month against 0.42 TWh in winter; June peaked at 2.05 TWh and December averaged 0.27 TWh.</li>
<li><strong>Complementarity:</strong> Additional summer solar (1.46 TWh/month) offset about 40% of the 3.68 TWh/month seasonal wind reduction.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Seasonal imbalance:</strong> Winter renewables averaged 10.75 TWh/month, 33.31% above summer (8.06 TWh), as solar only partly offset lower wind, hydro and biomass output.</li>
<li><strong>Wind variability:</strong> Monthly output ranged from 2.54 TWh (July 2021) to 10.37 TWh (December 2023), warranting investigation of weather, capacity, availability and curtailment.</li>
</ul>

_Each seasonal average covers 15 months._

The System Planning Team should test renewable complementarity using half-hourly data; seasonal totals do not establish simultaneous availability.

### 4. Electricity Supply and Interconnector Flows

#### Electricity Generation vs Demand — Widening difference between generation and demand

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/generation_vs_demand.png"><img src="assets/generation_vs_demand.png" alt="Electricity generation versus national and additional transmission demand" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Aligned seasonality:</strong> Generation and national demand generally rose in winter and declined in summer; monthly alignment does not establish half-hourly adequacy.</li>
<li><strong>Additional transmission demand:</strong> Additional transmission demand totalled 92.69 TWh, representing 7.34% of transmission system demand.</li>
</ul>

</td>
</tr>
</table>


<table width="100%">
<tr>
<td width="60%" valign="top">

<p><strong>Annual Generation and Demand Comparison (TWh)</strong></p>
<a href="assets/tables/annual-generation-and-demand-comparison-twh.png"><img src="assets/tables/annual-generation-and-demand-comparison-twh.png" width="453" alt="Annual Generation and Demand Comparison (TWh). Year | Generation | National Demand | Additional TSD | TSD | Difference; 2021 | 284.87 | 248.30 | 11.11 | 259.41 | 25.45; 2022 | 289.78 | 233.21 | 27.13 | 260.35 | 29.44; 2023 | 274.60 | 228.21 | 16.28 | 244.49 | 30.11; 2024 | 280.94 | 230.90 | 17.09 | 248.00 | 32.94; 2025 | 289.23 | 229.14 | 21.07 | 250.21 | 39.02; Total | 1,419.42 | 1,169.78 | 92.69 | 1,262.47 | 156.96"></a><p><em>TSD = Transmission system demand (National demand + Additional transmission demand).</em></p>

</td>
<td width="40%" valign="top">

<ul>
<li><strong>Changing composition:</strong> National demand declined by 7.72%, while transmission system demand declined by 3.55% as additional demand rose from 11.11 to 21.07 TWh.</li>
<li><strong>Exceptional 2022:</strong> Additional demand peaked at 27.13 TWh (10.42% of TSD), coinciding with net exports. Separate exports, station load and pumped-storage pumping before attributing the increase.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Widening difference:</strong> The annual generation–TSD difference widened from 25.45 to 39.02 TWh. Monthly averages rose from 2.12 to 3.25 TWh, against 2.62 TWh overall.</li>
</ul>

Different accounting boundaries mean this difference cannot establish surplus, unused capacity or oversupply.

#### Electricity Imports and Exports by Interconnector — Increasing but concentrated net imports

<table width="100%">
<tr>
<td width="62%" valign="middle">

<a href="assets/interconnector_flows.png"><img src="assets/interconnector_flows.png" alt="Electricity imports and exports by interconnector" width="100%"></a>

</td>
<td width="38%" valign="middle">

<ul>
<li><strong>Net importing position:</strong> Great Britain imported 166.62 TWh and exported 57.31 TWh across nine links, leaving 109.31 TWh of net imports.</li>
<li><strong>Rising net imports:</strong> Annual net imports rose by 28.58% (24.85 to 31.95 TWh), after peaking at 33.30 TWh in 2024.</li>
</ul>

</td>
</tr>
</table>

_Scope: Nine interconnectors; Greenlink lacked usable flow data (see caveats)._

#### Overall Interconnector Performance

<table width="100%">
<tr>
<td width="48%" valign="top">

<p><strong>Annual Interconnector Flows (2021–2025)</strong></p>
<a href="assets/tables/annual-interconnector-flows-2021-2025.png"><img src="assets/tables/annual-interconnector-flows-2021-2025.png" width="356" alt="Annual Interconnector Flows (2021–2025). Year | Gross Imports (TWh) | Gross Exports (TWh) | Net Imports (TWh); 2021 | 29.27 | 4.41 | +24.85; 2022 | 16.24 | 20.45 | −4.20; 2023 | 33.54 | 10.13 | +23.41; 2024 | 43.91 | 10.61 | +33.30; 2025 | 43.66 | 11.71 | +31.95; Total | 166.62 | 57.31 | +109.31"></a>

</td>
<td width="52%" valign="top">

<ul>


<li><strong>2022 reversal:</strong> 2022 was the only net-exporting year (4.20 TWh). Gross exports reached 20.45 TWh, representing 35.68% of five-year exports. The Interconnector Commercial Team should investigate this reversal.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Import recovery:</strong> Gross imports recovered from 16.24 TWh (2022) to 43.91 TWh (2024). In 2025, imports declined by 0.57%, exports rose by 10.34% and net imports declined by 1.35 TWh.</li>
</ul>

#### Individual Interconnector Performance

<table width="100%">
<tr>
<td width="59%" valign="top">

<p><strong>Annual Net Electricity Flows by Interconnector (TWh)</strong></p>
<a href="assets/tables/annual-net-electricity-flows-by-interconnector-twh.png"><img src="assets/tables/annual-net-electricity-flows-by-interconnector-twh.png" width="445" alt="Annual Net Electricity Flows by Interconnector (TWh). Interconnector | 2021 | 2022 | 2023 | 2024 | 2025 | Total; IFA | 9.35 | −3.01 | 5.90 | 10.11 | 10.34 | 32.69; NSL | 1.41 | 2.78 | 8.53 | 9.62 | 8.96 | 31.31; NEMO | 6.86 | 0.66 | 2.99 | 4.16 | 1.99 | 16.66; IFA2 | 4.32 | −3.88 | 3.13 | 4.15 | 5.71 | 13.44; ELECLINK | 0.01 | −3.10 | 3.84 | 5.19 | 5.89 | 11.82; BRITNED | 4.26 | 1.45 | 2.68 | 1.59 | 0.44 | 10.42; VIKING | 0.00 | 0.00 | 0.05 | 3.66 | 2.54 | 6.25; EAST_WEST | −0.50 | 0.61 | −1.68 | −2.68 | −1.68 | −5.93; MOYLE | −0.87 | 0.28 | −2.03 | −2.50 | −2.23 | −7.35; Total | 24.85 | −4.20 | 23.41 | 33.30 | 31.95 | 109.31"></a>

</td>
<td width="41%" valign="top">

<ul>
<li><strong>Concentration:</strong> IFA (32.69 TWh) and NSL (31.31 TWh) supplied 58.55% of aggregate net imports but 44.42% of gross imports, the more direct measure of import concentration.</li>
<li><strong>NSL:</strong> Net imports rose by 7.55 TWh (1.41 to 8.96 TWh), the largest absolute increase; October 2021 commissioning limits full-year comparability.</li>
<li><strong>ELECLINK and VIKING:</strong> ELECLINK shifted from 3.10 TWh net exports in partial-year 2022 to 5.89 TWh net imports in 2025. VIKING fell from 3.66 TWh in its first full year (2024) to 2.54 TWh in 2025.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>NEMO and BRITNED:</strong> NEMO net imports fell from 6.86 to 1.99 TWh; BRITNED declined by 89.66%, from 4.26 to 0.44 TWh.</li>
<li><strong>Net exporters:</strong> Only MOYLE and EAST_WEST were five-year net exporters (13.28 TWh combined). Both temporarily became net importers in 2022.</li>
</ul>

_Positive = net imports; negative = net exports. Viking Link’s 2021–2022 zeros predate commercial operations._

The Interconnector Operations Team should assess flow changes against operational coverage and availability, rather than treating volumes as capacity or utilisation indicators.

### 5. Seasonal and Hourly Demand Patterns

#### Average Demand Level by Month and Hour — Persistent evening peaks and seasonal variation

<table width="100%">
<tr>
<td width="62%" valign="middle">

<a href="assets/demand_heatmap.png"><img src="assets/demand_heatmap.png" alt="Average demand level by month and hour" width="100%"></a>

</td>
<td width="38%" valign="middle">

<ul>
<li><strong>Peak timing:</strong> Average demand peaked at 17:00 in November–January, 19:00 in April–September and 18:00 in February, March and October.</li>
<li><strong>Heatmap extremes:</strong> January at 17:00 had the highest average (41.22 GW), 2.29 times August at 04:00 (17.98 GW).</li>
</ul>

</td>
</tr>
</table>

The Demand Forecasting Team should reflect this seasonal shift in peak timing.

<table width="100%">
<tr>
<td width="43%" valign="top">

<p><strong>Seasonal Electricity Demand Levels (2021–2025)</strong></p>
<a href="assets/tables/seasonal-electricity-demand-levels-2021-2025.png"><img src="assets/tables/seasonal-electricity-demand-levels-2021-2025.png" width="316" alt="Seasonal Electricity Demand Levels (2021–2025). Season | Average (GW) | Minimum (GW) | Peak (GW) | Range (GW); Winter | 31.22 | 15.47 | 46.43 | 30.97; Spring | 25.94 | 12.80 | 42.48 | 29.67; Summer | 22.92 | 13.25 | 32.84 | 19.59; Autumn | 26.78 | 14.97 | 45.68 | 30.71"></a>

</td>
<td width="57%" valign="top">

<ul>
<li><strong>Seasonal demand:</strong> Winter averaged 31.22 GW, 36.25% above summer (22.92 GW); January and August averaged 32.47 and 22.77 GW.</li>
<li><strong>Evening peaks:</strong> Every month peaked between 17:00 and 19:59. Overall hourly demand peaked at 32.71 GW (18:00), 62.52% above 04:00 (20.13 GW).</li>
</ul>

</td>
</tr>
</table>

<ul>

<li><strong>Overnight troughs:</strong> Every month reached its lowest hourly average at 04:00, but January’s trough (23.27 GW) was 29.41% above August’s (17.98 GW).</li>

</ul>

_Minimum and peak demand are individual half-hourly observations._

#### Intraday Demand Variability — Greater fluctuations during winter

<table width="100%">
<tr>
<td width="43%" valign="top">

<p><strong>Intraday Demand Variability by Season</strong></p>
<a href="assets/tables/intraday-demand-variability-by-season.png"><img src="assets/tables/intraday-demand-variability-by-season.png" width="314" alt="Intraday Demand Variability by Season. Season | Trough (GW) | Peak (GW) | Peak Hour | Range (GW); Winter | 22.42 | 39.36 | 17:00 | 16.94; Spring | 20.49 | 31.61 | 19:00 | 11.12; Summer | 18.16 | 27.23 | 19:00 | 9.08; Autumn | 19.47 | 33.54 | 18:00 | 14.07"></a>

</td>
<td width="57%" valign="top">

<ul>
<li><strong>Winter variability:</strong> Winter’s average hourly profile ranged from 22.42 GW (04:00) to 39.36 GW (17:00). This 16.94 GW range was about 87% larger than summer’s 9.08 GW.</li>
<li><strong>Morning rise:</strong> Average winter demand rose by 42.73%, from 23.20 GW at 05:00 to 33.12 GW at 08:00, highlighting a balancing window for the System Operations Team.</li>
<li><strong>Evening contrast:</strong> At 17:00, winter demand averaged 39.36 GW, 13.32 GW above summer (26.05 GW).</li>
</ul>

</td>
</tr>
</table>

The System Planning Team and Asset Manager need consecutive half-hourly records and plant availability to assess actual ramping and flexibility needs, including storage.

#### Extreme Demand Conditions — Average patterns conceal exceptional requirements

<table width="100%">
<tr>
<td width="54%" valign="top">

<p><strong>Annual Electricity Demand Levels (2021–2025)</strong></p>
<a href="assets/tables/annual-electricity-demand-levels-2021-2025.png"><img src="assets/tables/annual-electricity-demand-levels-2021-2025.png" width="405" alt="Annual Electricity Demand Levels (2021–2025). Year | Minimum (GW) | Average (GW) | Peak (GW) | Range (GW); 2021 | 16.31 | 28.35 | 46.43 | 30.12; 2022 | 14.88 | 26.62 | 46.15 | 31.27; 2023 | 13.60 | 26.05 | 44.11 | 30.51; 2024 | 15.07 | 26.29 | 45.20 | 30.13; 2025 | 12.80 | 26.16 | 45.92 | 33.12; Overall change | −21.50% | −7.71% | −1.10% | +9.95%"></a>

</td>
<td width="46%" valign="top">

<ul>
<li><strong>Maximum:</strong> The peak of 46.43 GW occurred on 7 January 2021 at 17:00, consistent with winter evening peaks.</li>
<li><strong>Minimum:</strong> The minimum of 12.80 GW occurred on 25 May 2025 at 14:30, rather than during a typical overnight trough.</li>
<li><strong>Wider demand range:</strong> Average demand declined by 7.71%, the minimum by 21.50% and the peak by just 1.10%. The annual range widened by 9.95% (30.12 to 33.12 GW), highlighting balancing needs at both extremes.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Persistent peaks:</strong> All five annual peaks occurred on winter evenings; demand peaked at 44.11 GW in 2023 before recovering to 45.92 GW in 2025.</li>
</ul>

_Times use GB local time, including daylight saving._

The System Operations Team should test embedded solar, weather and calendar effects before attributing the daytime minimum.

## Recommendations

### 1. Distinguish domestic generation performance from overall supply growth

- Executive Team: Monitor domestic generation and import contribution quarterly, benchmarking domestic share against 2021 (89.06%) and 2025 (84.34%).
- Strategy Manager: Test 10%, 20% and 30% reductions in 2025 gross imports (scenarios, not forecasts), assessing replacement energy and half-hourly adequacy separately.

### 2. Evaluate solar expansion as a complement to wind generation

- Strategy Manager: Assess solar’s potential to complement June–August wind output using half-hourly demand overlap and development constraints.
- Asset Manager: Compare wind/solar mixes using half-hourly output, capacity and development costs to assess variability.
- Sustainability Manager: Track renewable volumes and shares against 2025 and monitor the 2.69 TWh/month winter–summer gap.

### 3. Investigate persistent peak demand before revising capacity requirements

- System Planning Team: Retain 46.43 GW as a historical stress-test benchmark alongside updated forecasts.
- Assess December–February supply adequacy (16:00–20:00) and flexibility using half-hourly demand, renewable and conventional generation availability, interconnectors, storage and demand-side response.
- Avoid proportionate capacity cuts based solely on annual demand.

### 4. Investigate the contrasting performance of gas, nuclear and biomass generation

- Operations Manager: Investigate the 2022–2024 gas decline using dispatch, maintenance, availability and capacity data.
- Compare nuclear output against retirements and planned/unplanned outages.
- Investigate biomass contraction and recovery using plant output, fuel availability and operating records.
- Asset Manager: Distinguish structural changes from temporary fluctuations to guide maintenance and investment decisions.

### 5. Assess exposure to major interconnectors and changing flow patterns

- System Planning Team: Test individual and simultaneous IFA/NSL outages during winter evening peaks to estimate replacement supply needs.
- Interconnector Commercial Team and Interconnector Operations Team: Investigate NEMO/BRITNED declines and the 2022 reversal using price differentials, capacity, availability, allocation and commissioning dates.

- Review rolling 12-month gross imports, exports and net flows after each link’s first full year, comparing capacity, outages and market conditions.

### 6. Introduce season-specific operational planning windows

- System Operations Team: Monitor winter peaks (16:00–19:00) and summer peaks (18:00–20:00), drawing on Demand Forecasting Team updates.
- Quantify winter morning ramping (05:00–08:00) using consecutive half-hourly data.
- Operations Manager: Review generation availability and coordinate planned maintenance with the System Operations Team before winter peaks.
- Investigate the 12.80 GW daytime minimum against embedded solar, weather and calendar effects to identify low-demand balancing needs.

## Clarifying Questions, Assumptions and Caveats

### Questions for Stakeholders Prior to Further Analysis

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><strong>Executive Team:</strong> What renewable targets, budgets and return requirements apply, and what level of import dependence is acceptable?</li>
<li><strong>Strategy Manager:</strong> What are the future demand, generation and cost projections, including planned plant closures and new interconnectors?</li>
<li><strong>Sustainability Manager:</strong> Which renewable electricity and emissions targets should progress be measured against?</li>
<li><strong>System Planning Team:</strong> What capacity, reserve and flexibility requirements apply, and how much dependable supply is available?</li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><strong>Asset Manager and Operations Manager:</strong> Can we access plant output, capacity, maintenance, outage, fuel and curtailment records to distinguish temporary issues from structural changes?</li>
<li><strong>System Operations Team and Demand Forecasting Team:</strong> What half-hourly balancing, forecast error, generation availability and demand-response data are available, and what seasonal thresholds require action?</li>
<li><strong>Interconnector Commercial Team and Interconnector Operations Team:</strong> Are capacity, outage, cross-border price and allocation data available to explain flow changes, and how is performance measured?</li>
</ul>

</td>
</tr>
</table>


### Assumptions and Caveats

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><strong>Scope:</strong> Great Britain (England, Scotland and Wales), 1 January 2021–31 December 2025; 87,648 half-hourly observations per cleaned dataset.</li>
<li><strong>Generation definition:</strong> The NESO generation mix includes imports and storage output; domestic generation excludes both.</li>
<li><strong>Renewable electricity definition and validation:</strong> Reconciliation identified inconsistent renewable classification. The revised calculation sums wind (including embedded wind), solar, hydro and biomass, excluding imports and storage. Renewable percentage uses total generation. The 2025 result (127.81 TWh, 44.19%) aligns with <a href="https://www.neso.energy/news/britains-energy-explained-2025-review">NESO’s 2025 annual review</a> (over 127 TWh, 44% at published precision).</li>
<li><strong>Categories:</strong> Renewables include wind, solar, hydro and biomass; non-renewables include gas, coal and nuclear. Mixed/unclassified includes imports, storage, other sources and reconciliation differences; it is not a purely renewable or non-renewable category.</li>
<li><strong>National demand and additional transmission demand:</strong> National demand excludes station consumption, pumped-storage pumping and exports, and does not fully capture embedded generation meeting demand directly. Additional transmission demand is transmission system demand minus national demand, covering these three excluded components (<a href="https://www.neso.energy/document/362671/download#page=27">NESO demand definitions</a>).</li>
<li><strong>Comparability:</strong> Different accounting boundaries prevent interpreting generation–demand differences as surplus, unmet demand, capacity or reliability. Reconciliation requires consistent treatment of embedded generation, imports, exports and storage.</li>
<li><strong>Interconnector scope:</strong> Greenlink is excluded: project data contain zeros in 2021–2022 and missing values in 2023–2025, despite commercial operations beginning in January 2025 (<a href="https://www.ofgem.gov.uk/consultation/post-construction-review-greenlink-interconnector-ireland">Ofgem</a>). All flow totals, rankings and shares cover the other nine links only.</li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><strong>Interconnector comparability:</strong> <a href="https://www.nationalgrid.com/national-grid-powers-worlds-longest-subsea-interconnector-between-uk-and-norway">NSL (Oct 2021)</a>, <a href="https://press.getlinkgroup.com/news/eleclink-goes-live-and-looks-forward-to-its-first-auctions-8324-0791e.html">ElecLink (May 2022)</a> and <a href="https://www.nationalgrid.com/national-grid-announces-commercial-operations-viking-link-worlds-longest-land-and-subsea">Viking Link (Dec 2023)</a> began operations within the study period (National Grid and Getlink); partial years are not directly comparable with full operational years.</li>
<li><strong>Interconnector measures:</strong> Generation imports are positive net imports; demand data show directional flows. Net contribution uses aggregate net imports, reduced by net exports. Energy flows cannot establish utilisation, efficiency, profitability or dependable capacity.</li>
<li><strong>Units:</strong> Half-hourly MW × 0.5 = MWh; total MWh ÷ 1,000,000 = TWh. Demand levels use GW; shares use aggregated volumes rather than averaged percentages.</li>
<li><strong>Time:</strong> Winter Dec–Feb; spring Mar–May; summer Jun–Aug; autumn Sep–Nov. Hourly demand uses GMT/BST. Monthly energy varies with month length.</li>
<li><strong>Generation performance:</strong> Output cannot establish capacity, capacity factors, efficiency or profitability. Weather, maintenance, availability, curtailment, fuel costs and dispatch effects are not quantified.</li>
<li><strong>Demand variability:</strong> Minimum/peak are individual half-hourly observations; heatmap values are monthly/hourly averages. Average differences cannot measure ramping or establish simultaneous renewable availability.</li>
<li><strong>Interpretation:</strong> Historical descriptive analysis, not causal inference or forecasting. Adequacy, infrastructure needs and investment returns require further technical and commercial evidence.</li>
</ul>

</td>
</tr>
</table>
