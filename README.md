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

This independent analysis uses NESO half-hourly data to examine Great Britain's electricity supply and demand (2021–2025). It is intended to help the Executive Team, together with stakeholders in strategy, sustainability, generation, system planning and interconnector operations, assess the generation mix, supply dependencies and demand patterns.

### Business Objectives

- **Evaluate electricity sector performance:** Benchmark generation, renewable electricity and national demand trends, growth and variability.
- **Assess the energy transition:** Assess category and technology shifts to guide renewable expansion and portfolio strategy.
- **Evaluate cross-border electricity flows:** Measure imports, exports and interconnector contributions to supply dependencies.
- **Support system and operational planning:** Identify seasonal/hourly demand, peaks, generation variability and supply–demand patterns.
- **Identify strategic opportunities and risks:** Assess supply dependencies and technology concentration to inform investment and infrastructure planning.

### Project Resources

- See the interactive dashboard: [Power BI dashboard](03_Dashboard/GB_Electricity_Dashboard.pbix).
- See the raw data, data preparation and clean data: [Data files](01_Data/).
- See the SQL queries used for data validation, modelling, reconciliation and KPI checks: [Data validation](02_SQL_Queries/01_Data_Validation.sql), [Data modelling](02_SQL_Queries/02_Data_Modelling.sql), [Data reconciliation](02_SQL_Queries/03_Data_Reconciliation.sql), [KPI validation](02_SQL_Queries/04_KPI_Validation.sql).
- See the workbook with calculations and tables supporting the findings: [Supporting analysis](04_Supporting_Analysis_and_Documentation/GB_Electricity_Supporting_Analysis.xlsx).
- See the methodology, data definitions, quality checks and calculations: [Project documentation](04_Supporting_Analysis_and_Documentation/GB_Electricity_Technical_Documentation.xlsx).

## North Star Metrics

The key insights and recommendations focus on the following areas to analyse supply and demand:

- **Generation (TWh):** Electricity across the NESO generation mix, including imports and storage output; not domestic production alone.
- **Renewable Electricity (TWh):** Electricity from wind, solar, hydro and biomass.
- **National Demand (TWh):** National electricity demand met through the transmission network, excluding the additional demand components defined in the caveats.

## Executive Summary

In 2021–2025, generation totalled 1,419.42 TWh, renewable electricity 561.04 TWh (39.53%) and national demand 1,169.78 TWh. Although total generation ended the period close to its 2021 level, the mix of sources supplying electricity changed substantially. Annual demand declined, but peak requirements remained comparatively high.

### Key Findings

- **Domestic generation weakened:** Total generation rose 1.53%; domestic generation fell 3.86% and imports in the mix rose 49.88%.
- **Renewables reshaped the mix:** Renewable output rose 32.82%; share grew from 33.78% to 44.19%. Renewables surpassed conventional generation in 2024 as wind overtook gas.
- **Growth was concentrated:** Wind and solar accounted for 96.69% of net renewable growth. Higher summer solar output offset about 40% of the seasonal wind reduction in monthly energy terms; winter renewable output was still 33.31% higher than summer.
- **Net imports were concentrated:** IFA and NSL contributed 58.55% of the aggregate 109.31 TWh net flow across nine links; 2022 was the exceptional net-exporting year.
- **Peaks persisted:** Annual demand fell 7.72%, peak demand just 1.10%; the annual demand range widened 9.95%.

### Key Recommendations

- **Domestic generation:** Track domestic generation separately from imports and storage to identify supply dependencies.
- **Renewable diversification:** Assess additional solar to complement weaker summer wind.
- **Capacity planning:** Retain historical peak demand benchmarks despite falling annual demand.
- **Generation portfolio:** Investigate gas and nuclear declines and biomass variability to assess supply resilience.
- **Interconnector resilience:** Test IFA/NSL disruption during winter peaks, taking account of actual import capability and availability.
- **Operational planning:** Prioritise winter evening peaks, seasonal troughs and investigation of the winter morning demand rise when allocating operational resources.

## Dataset Structure and ERD

Each cleaned NESO dataset contains 87,648 half-hourly observations (2021–2025). The Power BI model uses a shared date dimension with one-to-many relationships to four analytical views.

<p align="center"><a href="assets/erd.png"><img src="assets/erd.png" alt="Simplified Power BI entity relationship diagram" width="520"></a></p>

## Insights Deep-Dive

_Changes and shares are calculated using unrounded workbook values; displayed figures are rounded. Percentage-point changes compare shares, while percentage changes compare quantities. Tables use the existing supporting analysis workbook and its underlying query data._

### 1. Electricity Supply and Demand Trends

<p align="center"><a href="assets/kpi_summary.png"><img src="assets/kpi_summary.png" alt="Generation, renewable electricity and national demand KPIs" width="1200"></a></p>

<table width="100%">
<tr>
<td width="60%" valign="top">

<p><strong>Annual Electricity Performance (2021–2025)</strong></p>
<a href="assets/tables/annual-electricity-performance-2021-2025.png"><img src="assets/tables/annual-electricity-performance-2021-2025.png" width="453" alt="Annual Electricity Performance (2021–2025). Year | Generation (TWh) | Renewable (TWh) | Demand (TWh) | Renewable (%); 2021 | 284.87 | 96.22 | 248.30 | 33.78%; 2022 | 289.78 | 108.79 | 233.21 | 37.54%; 2023 | 274.60 | 109.11 | 228.21 | 39.73%; 2024 | 280.94 | 119.12 | 230.90 | 42.40%; 2025 | 289.23 | 127.81 | 229.14 | 44.19%; Overall change | +1.53% | +32.82% | −7.72% | +10.41 pp"></a>

</td>
<td width="40%" valign="top">

<p>Monthly averages were 23.66 TWh for generation and 19.50 TWh for demand. The annual comparison shows that renewable electricity expanded considerably while total generation remained relatively stable and national demand settled at a lower level.</p>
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
<li><strong>Contraction and recovery:</strong> Generation rose 1.73% (2022), fell 5.24% to 274.60 TWh (2023), then recovered 5.33% to 289.23 TWh (2025), just below the 2022 peak.</li>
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
<li><strong>Domestic decline:</strong> Total generation rose 1.53%, but domestic output fell 3.86% and imports rose 49.88%. Domestic share fell from 89.06% to 84.34%; the Executive Team should distinguish overall supply recovery from domestic recovery.</li>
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
<li><strong>Sustained expansion:</strong> Renewable output increased every year, from 96.22 TWh in 2021 to 127.81 TWh in 2025 (+32.82%). Its share rose from 33.78% to 44.19% (+10.41 pp), showing that renewables became more important to supply even without substantial growth in total generation.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Uneven growth:</strong> Annual growth: +13.06% (2022), +0.29% (2023), +9.18% (2024), +7.29% (2025). In 2023, total generation fell 5.24%; renewable share rose 2.19 pp despite minimal output growth. The Sustainability Manager should therefore track renewable volumes alongside percentage shares.</li>
</ul>

<ul>
<li><strong>Seasonality and extremes:</strong> December averaged 11.37 TWh, 45.37% above July (7.82 TWh). Monthly output ranged from 5.87 TWh (July 2021) to 13.05 TWh (December 2025).</li>
</ul>

The Strategy Manager and System Planning Team should assess diversification and flexibility to address the seasonal gap.

#### National Demand — Contraction followed by stabilisation

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/national_demand.png"><img src="assets/national_demand.png" alt="Monthly national electricity demand" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Contraction and stabilisation:</strong> Demand fell 8.09%, from 248.30 TWh (2021) to 228.21 TWh (2023), rose 1.18% (2024), then fell 0.76% (2025). By 2025, demand was only 0.41% above its 2023 level and remained 7.72% below 2021, suggesting stabilisation rather than a sustained recovery.</li>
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
<li><strong>Persistent peaks:</strong> Peak demand fell just 1.10%, from 46.43 to 45.92 GW, despite annual demand falling 7.72%. For the System Planning Team, this distinction matters: a decline in annual national demand does not necessarily reduce the capacity needed at peak times.</li>
</ul>

</td>
</tr>
</table>



**Monthly seasonality and extremes (TWh)**

| Metric | Highest monthly average | Lowest monthly average | Average gap (%) | Highest individual month | Lowest individual month |
| :--- | ---: | ---: | ---: | ---: | ---: |
| Total Generation | January 27.51 | June 21.30 | 29.18% | Jan 2025: 28.46 | Jun 2023: 20.23 |
| Renewable Electricity | December 11.37 | July 7.82 | 45.37% | Dec 2025: 13.05 | Jul 2021: 5.87 |
| National Demand | January 24.16 | June 16.45 | 46.89% | Jan 2021: 25.13 | Jun 2025: 15.73 |


### 2. Electricity Generation Mix

Relatively stable total generation concealed a substantial redistribution between conventional sources, renewables and imports. The source and category comparisons distinguish which technologies gained or lost importance.

#### Annual Electricity Mix by Source — Wind overtakes gas as the leading source

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/generation_mix_by_source.png"><img src="assets/generation_mix_by_source.png" alt="Annual electricity mix by source" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Leading sources:</strong> Gas supplied 455.15 TWh (32.07%), wind 386.84 TWh (27.25%) and nuclear 198.96 TWh (14.02%): 73.34% combined.</li>
<li><strong>Gas decline:</strong> Gas fell from 111.25 TWh (2022 peak) to 72.62 TWh (2024). Despite a 6.46% recovery in 2025, output remained 27.94% below 2021; share fell from 37.66% to 26.73%.</li>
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
<li><strong>Wind overtakes gas:</strong> Wind rose annually from 62.17 to 85.85 TWh (+38.07%), overtaking gas in 2024 and reaching 29.68% of generation in 2025.</li>
<li><strong>Declining nuclear and coal generation:</strong> Nuclear output fell 21.34% and coal fell from 4.97 TWh to effectively zero following closure of Ratcliffe-on-Soar, Britain's last coal-fired power station, on 30 September 2024. Their combined share fell from 16.99% to 11.81%. (<a href="https://assets.publishing.service.gov.uk/media/69cd13235cf899414a0bc616/Energy_Trends_March_2026.pdf#page=5">DESNZ, Energy Trends, March 2026</a>).</li>
<li><strong>Import growth:</strong> Imports rose 49.88%, from 29.35 to 43.99 TWh; share grew from 10.30% to 15.21%. Imports overtook nuclear in 2024 to rank third.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Solar growth:</strong> Solar grew fastest among renewable technologies (+58.25%), while wind contributed the largest absolute increase. The Asset Manager should consider both growth measures, as a high growth rate can reflect a smaller starting base.</li>
</ul>



**Selected annual generation source values and shares**

| Source | 2022 (TWh) | 2023 (TWh) | 2024 (TWh) | 2025 (TWh) | 2021 share | 2025 share | 5-year total (TWh) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Gas | 111.25 | 86.71 | 72.62 | 77.31 | 37.66% | 26.73% | 455.15 |
| Wind | 77.22 | 78.95 | 82.65 | 85.85 | 21.83% | 29.68% | 386.84 |
| Nuclear | 44.73 | 38.30 | 38.37 | 34.15 | 15.24% | 11.81% | 198.96 |
| Imports | 16.27 | 33.50 | 44.04 | 43.99 | 10.30% | 15.21% | 167.14 |
| Biomass | 14.97 | 13.36 | 18.82 | 19.93 | 6.68% | 6.89% | 86.10 |
| Solar | 13.27 | 13.55 | 14.06 | 18.66 | 4.14% | 6.45% | 71.34 |
| Coal | 4.27 | 2.76 | 1.57 | 0.000123 | 1.75% | 0.00% | 13.58 |


_The 2025 coal value (0.00 TWh) and change (−100.00%) are rounded. The dataset retains a residual 0.000123 TWh (123 MWh). NESO describes 2025 as the first full calendar year without coal generation; this small residual does not establish continued coal-fired station operation ([NESO 2025 review](https://www.neso.energy/news/britains-energy-explained-2025-review))._

Total generation increased by only 4.36 TWh. The expansion of renewables and imports largely offset conventional declines, so the modest net increase understates the shift in the generation mix.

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

- **Conventional decline:** Non-renewables fell 44.20 TWh (−28.40%); gas accounted for 67.79% of the decline.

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
<li><strong>Partial offset:</strong> Renewable growth of 31.58 TWh offset 71.45% of the conventional decline in annual energy terms; mixed/unclassified growth more than offset the remainder.</li>
<li><strong>Mixed/unclassified growth:</strong> Output rose from 32.98 to 49.96 TWh; share rose from 11.58% to 17.27%. The increase in imports was equivalent to about 86% of the category's net growth.</li>
</ul>

The System Planning Team and Strategy Manager should assess renewables alongside conventional generation, storage, flexibility and interconnector availability. Annual volumes cannot establish dependable peak capacity.

### 3. Renewable Electricity Performance

#### Renewable Electricity Generation by Source — Growth remains concentrated in wind and solar

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/renewable_generation_by_source.png"><img src="assets/renewable_generation_by_source.png" alt="Renewable electricity generation by source" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Concentration:</strong> Wind supplied 386.84 TWh (68.95%) of renewables, then biomass (15.35%), solar (12.72%) and hydro (2.99%). Wind and solar supplied 81.67% combined.</li>
<li><strong>Wind-led expansion:</strong> Wind supplied 23.67 TWh (74.95%) of net renewable growth.</li>
</ul>

</td>
</tr>
</table>

Wind’s share of renewable electricity peaked at 72.36% in 2023 before falling to 67.17% in 2025 despite rising output, as the other renewable sources grew collectively.

<table width="100%">
<tr>
<td width="62%" valign="top">

<p><strong>Contribution to Renewable Electricity Growth (2021–2025)</strong></p>
<a href="assets/tables/contribution-to-renewable-electricity-growth-2021-2025.png"><img src="assets/tables/contribution-to-renewable-electricity-growth-2021-2025.png" width="470" alt="Contribution to Renewable Electricity Growth (2021–2025). Source | Total (TWh) | Renewable share (%) | Growth (TWh) | Growth (%) | Growth share (%); Wind | 386.84 | 68.95% | +23.67 | +38.07% | 74.95%; Solar | 71.34 | 12.72% | +6.87 | +58.25% | 21.75%; Biomass | 86.10 | 15.35% | +0.92 | +4.81% | 2.90%; Hydro | 16.76 | 2.99% | +0.13 | +3.98% | 0.41%; Total | 561.04 | 100.00% | +31.58 | +32.82% | 100.00%"></a>

</td>
<td width="38%" valign="top">

<ul>
<li><strong>Solar acceleration:</strong> Solar output rose 58.25%, with about two-thirds of the increase occurring in 2024–2025. Its share of renewable generation grew from 12.26% to 14.60%, modestly reducing the dominance of wind.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Biomass variability:</strong> Biomass fell 29.76% (2021–2023), then recovered 49.22% to 19.93 TWh in 2025. Share fell from 19.76% to 15.60%; investigate availability, maintenance and fuel supply.</li>
<li><strong>Hydro:</strong> Hydro remained the smallest renewable source. Output grew 3.98%, but its share fell from 3.36% to 2.63% as renewable electricity expanded more rapidly overall.</li>
</ul>

Wind and solar drove 96.69% of net renewable growth; the Sustainability Manager and Asset Manager should consider this concentration when evaluating diversification.



**Annual renewable source contribution (%)**

| Source | 2021 | 2022 | 2023 | 2024 | 2025 |
| :--- | ---: | ---: | ---: | ---: | ---: |
| Wind | 64.62% | 70.98% | 72.36% | 69.39% | 67.17% |
| Solar | 12.26% | 12.20% | 12.42% | 11.81% | 14.60% |
| Biomass | 19.76% | 13.76% | 12.24% | 15.80% | 15.60% |
| Hydro | 3.36% | 3.06% | 2.98% | 3.01% | 2.63% |


#### Seasonal Renewable Generation — Solar partially offsets lower summer wind output

<table width="100%">
<tr>
<td width="44%" valign="top">

<p><strong>Average Monthly Renewable Generation by Season (2021–2025)</strong></p>
<a href="assets/tables/average-monthly-renewable-generation-by-season-2021-2025.png"><img src="assets/tables/average-monthly-renewable-generation-by-season-2021-2025.png" width="317" alt="Average Monthly Renewable Generation by Season (2021–2025). Source | Winter (TWh) | Spring (TWh) | Summer (TWh) | Autumn (TWh); Wind | 8.36 | 5.68 | 4.68 | 7.08; Solar | 0.42 | 1.60 | 1.88 | 0.86; Biomass | 1.57 | 1.34 | 1.34 | 1.49; Hydro | 0.40 | 0.24 | 0.17 | 0.31; Total | 10.75 | 8.86 | 8.06 | 9.73"></a>

</td>
<td width="56%" valign="top">

<ul>
<li><strong>Wind:</strong> Winter output averaged 8.36 TWh/month, 78.61% above summer (4.68 TWh); December averaged 9.08 TWh and July 4.31 TWh.</li>
<li><strong>Solar:</strong> Summer averaged 1.88 TWh/month vs 0.42 TWh in winter; June peaked at 2.05 TWh and December fell to 0.27 TWh.</li>
<li><strong>Complementarity:</strong> Summer solar produced an additional 1.46 TWh/month compared with winter, offsetting about 40% of the seasonal reduction in wind output (3.68 TWh/month).</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Seasonal imbalance:</strong> Winter renewables averaged 10.75 TWh/month, 33.31% above summer (8.06 TWh). Solar only partly offset lower wind, hydro and biomass.</li>
<li><strong>Wind variability:</strong> Monthly output ranged from 2.54 TWh (July 2021) to 10.37 TWh (December 2023); investigate weather, capacity, availability and curtailment.</li>
</ul>



**Wind and solar monthly comparison (TWh)**

| Source | Highest monthly average | Lowest monthly average | Highest individual month | Lowest individual month |
| :--- | ---: | ---: | ---: | ---: |
| Wind | Dec: 9.08 | Jul: 4.31 | Dec 2023: 10.37 | Jul 2021: 2.54 |
| Solar | Jun: 2.05 | Dec: 0.27 | — | — |


_Each seasonal average covers 15 calendar months; see Assumptions and Caveats for definitions._

Seasonal energy complementarity supports investigating diversification, but does not establish simultaneous solar availability during low-wind events. The System Planning Team should assess simultaneous half-hourly supply, demand and flexibility, including storage and interconnectors.

### 4. Electricity Supply and Interconnector Flows

#### Electricity Generation vs Demand — Widening difference between generation and demand

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/generation_vs_demand.png"><img src="assets/generation_vs_demand.png" alt="Electricity generation versus national and additional transmission demand" width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><strong>Aligned seasonality:</strong> Generation and national demand generally rose in winter and fell in summer.</li>
<li><strong>Additional transmission demand:</strong> National demand totalled 1,169.78 TWh; additional transmission demand was 92.69 TWh (7.34% of transmission system demand).</li>
</ul>

</td>
</tr>
</table>

These recurring seasonal patterns provide a starting point for seasonal planning, but monthly totals do not show whether supply coincided with demand at shorter intervals.

<table width="100%">
<tr>
<td width="60%" valign="top">

<p><strong>Annual Generation and Demand Comparison (TWh)</strong></p>
<a href="assets/tables/annual-generation-and-demand-comparison-twh.png"><img src="assets/tables/annual-generation-and-demand-comparison-twh.png" width="453" alt="Annual Generation and Demand Comparison (TWh). Year | Generation | National Demand | Additional TSD | TSD | Difference; 2021 | 284.87 | 248.30 | 11.11 | 259.41 | 25.45; 2022 | 289.78 | 233.21 | 27.13 | 260.35 | 29.44; 2023 | 274.60 | 228.21 | 16.28 | 244.49 | 30.11; 2024 | 280.94 | 230.90 | 17.09 | 248.00 | 32.94; 2025 | 289.23 | 229.14 | 21.07 | 250.21 | 39.02; Total | 1,419.42 | 1,169.78 | 92.69 | 1,262.47 | 156.96"></a><p><em>TSD = transmission system demand.</em></p>

</td>
<td width="40%" valign="top">

<ul>
<li><strong>Changing composition:</strong> National demand fell 7.72%, but transmission system demand fell just 3.55% as additional demand rose from 11.11 to 21.07 TWh.</li>
<li><strong>Exceptional 2022:</strong> Additional demand peaked at 27.13 TWh (10.42% of transmission system demand), coinciding with net exports. Exports are included in additional transmission demand; the coincidence warrants a breakdown of exports, station load and pumped-storage pumping, without attributing the entire increase to exports.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Widening difference:</strong> The annual difference between generation and transmission system demand widened from 25.45 TWh in 2021 to 39.02 TWh in 2025. The corresponding monthly averages grew from 2.12 to 3.25 TWh, compared with 2.62 TWh over the full period.</li>
</ul>

Different accounting boundaries preclude treating the difference as surplus, unused capacity or oversupply. Monthly totals cannot establish half-hourly adequacy.

#### Electricity Imports and Exports by Interconnector — Increasing but concentrated net imports

<table width="100%">
<tr>
<td width="50%" valign="middle">

<a href="assets/interconnector_flows.png"><img src="assets/interconnector_flows.png" alt="Electricity imports and exports by interconnector" width="100%"></a>

</td>
<td width="50%" valign="middle">

<ul>
<li><strong>Net importing position:</strong> Over the five years, the nine included interconnectors recorded 166.62 TWh of imports into Great Britain and 57.31 TWh of exports, resulting in net imports of 109.31 TWh.</li>
<li><strong>Rising net imports:</strong> Annual net imports rose 28.58%, from 24.85 to 31.95 TWh, after peaking at 33.30 TWh in 2024.</li>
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


<li><strong>2022 reversal:</strong> Unlike the other four years, 2022 ended with net exports of 4.20 TWh. Gross exports reached 20.45 TWh, representing 35.68% of all exports over the five years. The Interconnector Commercial Team should review price differentials, availability and market conditions to understand this reversal.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Import recovery:</strong> Gross imports recovered from 16.24 TWh (2022) to 43.91 TWh (2024). In 2025, imports fell 0.57%, exports rose 10.34% and net imports fell 1.35 TWh.</li>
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
<li><strong>Concentration:</strong> IFA (32.69 TWh) and NSL (31.31 TWh) accounted for 58.55% of aggregate net imports, but 44.42% of gross imports. The gross share is more directly relevant to import concentration; neither measure establishes dependable capacity.</li>
<li><strong>NSL:</strong> Net imports rose from 1.41 to 8.96 TWh (+7.55 TWh), the largest absolute increase between the two calendar years. NSL commenced commercial operations in October 2021, so this is not a like-for-like full-year comparison.</li>
<li><strong>ELECLINK and VIKING:</strong> ELECLINK shifted from 3.10 TWh net exports in its partial first commercial year (2022) to 5.89 TWh net imports (2025). VIKING fell from 3.66 TWh net imports (2024, its first full calendar year of operations) to 2.54 TWh (2025).</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>NEMO and BRITNED:</strong> NEMO net imports fell from 6.86 to 1.99 TWh; BRITNED fell 89.66%, from 4.26 to 0.44 TWh. Investigate prices, allocation, competing routes and outages.</li>
<li><strong>Net exporters:</strong> MOYLE and EAST_WEST alone were five-year net exporters (13.28 TWh combined). Both became net importers in 2022, then reverted from 2023.</li>
</ul>

_Positive = net imports; negative = net exports. Totals use unrounded values. Viking Link’s 2021–2022 entries are pre-operational periods, not evidence of measured zero flows._



**IFA and NSL contribution to cross-border flows (2021–2025)**

| Link | Gross imports (TWh) | Gross exports (TWh) | Net flow (TWh) | Gross import share | Net flow share |
| :--- | ---: | ---: | ---: | ---: | ---: |
| IFA | 39.73 | 7.04 | 32.69 | 23.84% | 29.90% |
| NSL | 34.28 | 2.97 | 31.31 | 20.58% | 28.65% |
| Combined | 74.01 | 10.02 | 64.00 | 44.42% | 58.55% |
| All nine | 166.62 | 57.31 | 109.31 | 100.00% | 100.00% |


The Interconnector Commercial Team and Interconnector Operations Team should compare flows with transfer capacity, outages and price differentials, accounting for commissioning dates. Volumes alone cannot establish efficiency, utilisation or profitability.

### 5. Seasonal and Hourly Demand Patterns

#### Average Demand Level by Month and Hour — Persistent evening peaks and seasonal variation

<table width="100%">
<tr>
<td width="50%" valign="middle">

<a href="assets/demand_heatmap.png"><img src="assets/demand_heatmap.png" alt="Average demand level by month and hour" width="100%"></a>

</td>
<td width="50%" valign="middle">

<ul>
<li><strong>Peak timing:</strong> Average demand peaked at 17:00 in November–January, 19:00 in April–September and 18:00 in February, March and October.</li>
<li><strong>Heatmap extremes:</strong> January at 17:00 had the highest average demand level (41.22 GW), 2.29 times the lowest average in August at 04:00 (17.98 GW).</li>
</ul>

</td>
</tr>
</table>

The Demand Forecasting Team and System Operations Team should reflect this seasonal shift in forecasts and operational monitoring.

<table width="100%">
<tr>
<td width="43%" valign="top">

<p><strong>Seasonal Electricity Demand Levels (2021–2025)</strong></p>
<a href="assets/tables/seasonal-electricity-demand-levels-2021-2025.png"><img src="assets/tables/seasonal-electricity-demand-levels-2021-2025.png" width="316" alt="Seasonal Electricity Demand Levels (2021–2025). Season | Average (GW) | Minimum (GW) | Peak (GW) | Range (GW); Winter | 31.22 | 15.47 | 46.43 | 30.97; Spring | 25.94 | 12.80 | 42.48 | 29.67; Summer | 22.92 | 13.25 | 32.84 | 19.59; Autumn | 26.78 | 14.97 | 45.68 | 30.71"></a>

</td>
<td width="57%" valign="top">

<ul>
<li><strong>Seasonal demand:</strong> Winter averaged 31.22 GW, 36.25% above summer (22.92 GW); January averaged 32.47 GW and August 22.77 GW.</li>
<li><strong>Evening peaks:</strong> Every month peaked between 17:00 and 19:59. Overall hourly demand peaked at 32.71 GW (18:00), 62.52% above 20.13 GW (04:00).</li>
</ul>

</td>
</tr>
</table>

<ul>

<li><strong>Overnight troughs:</strong> Average hourly demand reached its lowest level at 04:00 in every month. However, January's trough (23.27 GW) was 29.41% higher than August's (17.98 GW), showing that even overnight demand varies substantially by season.</li>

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
<li><strong>Winter variability:</strong> Winter's average hourly demand profile ranged from 22.42 GW at 04:00 to 39.36 GW at 17:00. This 16.94 GW range was about 87% greater than summer's 9.08 GW, indicating greater intraday variation in the average winter demand profile.</li>
<li><strong>Morning rise:</strong> Average winter demand rose from 23.20 GW (05:00) to 33.12 GW (08:00), +42.73%. The System Operations Team should monitor balancing requirements and available generation.</li>
<li><strong>Evening contrast:</strong> At 17:00, winter averaged 39.36 GW vs summer's 26.05 GW (13.32 GW difference).</li>
</ul>

</td>
</tr>
</table>

The System Planning Team and Asset Manager should combine seasonal demand profiles with half-hourly plant availability and supply data to assess flexibility and storage needs. Actual ramping requires consecutive half-hourly records, not average hourly differences.



**Selected demand averages (GW)**

| Comparison | First average | Second average |
| :--- | ---: | ---: |
| Calendar month | January: 32.47 | August: 22.77 |
| All-period hourly profile | 04:00: 20.13 | 18:00: 32.71 |
| Winter morning profile | 05:00: 23.20 | 08:00: 33.12 |
| 17:00 seasonal comparison | Winter: 39.36 | Summer: 26.05 |


#### Extreme Demand Conditions — Average patterns conceal exceptional requirements

<table width="100%">
<tr>
<td width="54%" valign="top">

<p><strong>Annual Electricity Demand Levels (2021–2025)</strong></p>
<a href="assets/tables/annual-electricity-demand-levels-2021-2025.png"><img src="assets/tables/annual-electricity-demand-levels-2021-2025.png" width="405" alt="Annual Electricity Demand Levels (2021–2025). Year | Minimum (GW) | Average (GW) | Peak (GW) | Range (GW); 2021 | 16.31 | 28.35 | 46.43 | 30.12; 2022 | 14.88 | 26.62 | 46.15 | 31.27; 2023 | 13.60 | 26.05 | 44.11 | 30.51; 2024 | 15.07 | 26.29 | 45.20 | 30.13; 2025 | 12.80 | 26.16 | 45.92 | 33.12; Overall change | −21.50% | −7.71% | −1.10% | +9.95%"></a>

</td>
<td width="46%" valign="top">

<ul>
<li><strong>Maximum:</strong> 46.43 GW on 7 January 2021 at 17:00, consistent with winter evening peaks.</li>
<li><strong>Minimum:</strong> 12.80 GW on 25 May 2025 at 14:30: an exceptional daytime rather than typical overnight trough.</li>
<li><strong>Wider demand range:</strong> Average demand fell 7.71%, while the minimum fell 21.50% and the peak declined just 1.10%. The annual range widened 9.95%, from 30.12 to 33.12 GW, reinforcing the need to plan for both high and low demand conditions.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Persistent peaks:</strong> All five annual peaks occurred on winter evenings. Peak demand fell to 44.11 GW in 2023, then recovered to 45.92 GW in 2025.</li>
</ul>



**Annual demand extremes — dates and times**

| Year | Minimum (GW) | Minimum date/time | Peak (GW) | Peak date/time |
| :--- | ---: | ---: | ---: | ---: |
| 2021 | 16.31 | 08 Aug 2021 05:30 | 46.43 | 07 Jan 2021 17:00 |
| 2022 | 14.88 | 12 Jun 2022 05:00 | 46.15 | 15 Dec 2022 17:00 |
| 2023 | 13.60 | 16 Jul 2023 05:30 | 44.11 | 23 Jan 2023 17:30 |
| 2024 | 15.07 | 22 Aug 2024 04:30 | 45.20 | 15 Jan 2024 17:30 |
| 2025 | 12.80 | 25 May 2025 14:30 | 45.92 | 09 Jan 2025 17:00 |


_Times use GB local time, including daylight saving._

The System Operations Team should investigate balancing at peaks and troughs. Test embedded solar, weather and calendar effects before attributing the daytime minimum. Annual demand alone cannot establish infrastructure needs.

## Recommendations

### 1. Distinguish domestic generation performance from overall supply growth

- Executive Team: track domestic generation and import contribution quarterly; benchmark domestic share against 89.06% (2021) and 84.34% (2025).
- Strategy Manager: test illustrative 10%, 20% and 30% reductions in 2025 gross imports (scenario assumptions, not forecasts); assess annual replacement energy and half-hourly adequacy separately.

### 2. Evaluate solar expansion as a complement to wind generation

- Strategy Manager: assess whether additional solar could complement lower summer wind output in June–August, using half-hourly overlap with demand and accounting for development constraints.
- Asset Manager: compare wind-to-solar mixes using half-hourly output, installed capacity and development costs to assess potential variability reductions.
- Sustainability Manager: track renewable energy percentage and generation volumes against the 2025 baseline, and monitor the winter–summer output gap (2.69 TWh/month).

### 3. Investigate persistent peak demand before revising capacity requirements

- System Planning Team: retain 46.43 GW as a historical stress-test benchmark alongside updated peak forecasts.
- Assess half-hourly supply in December–February, 16:00–20:00, using demand, renewables, conventional availability and interconnector flows.
- Assess storage, flexible generation and demand-side response against requirements; avoid proportionate capacity cuts based solely on annual demand.

### 4. Investigate the contrasting performance of gas, nuclear and biomass generation

- Operations Manager: examine the 2022–2024 gas decline against dispatch, availability, maintenance and capacity changes.
- Compare nuclear output with retirement dates and planned/unplanned outages to distinguish permanent and temporary constraints.
- Investigate biomass contraction (2021–2023) and recovery (2023–2025) using plant-level output, fuel availability and operating records.
- Asset Manager: distinguish structural decline from temporary fluctuations in technology reviews to guide maintenance, intervention and long-term decisions.

### 5. Assess exposure to major interconnectors and changing flow patterns

- System Planning Team: test individual and simultaneous IFA/NSL unavailability during winter evening peaks to estimate alternative supply needs.
- Interconnector Commercial Team and Interconnector Operations Team: investigate NEMO/BRITNED declines against price differentials, transfer capacity, outages and allocation.
- Investigate the 2022 net-exporting position using cross-border price differences, link availability and dates of commercial entry to understand when similar reversals might occur.
- Review each link's gross imports, exports, net flow and direction on a rolling 12-month basis once each link has a full operational year, comparing with capacity, outages and market conditions to help distinguish commercial changes from infrastructure constraints.

### 6. Introduce season-specific operational planning windows

- System Operations Team: monitor winter peaks (16:00–19:00) and summer peaks (18:00–20:00), using updated forecasts from the Demand Forecasting Team.
- Quantify ramp magnitude and speed using consecutive half-hourly data during winter 05:00–08:00.
- Operations Manager: review planned outages and generation availability ahead of winter peaks; coordinate maintenance with the System Operations Team where appropriate.
- Investigate the 12.80 GW daytime minimum (25 May 2025) against embedded solar, weather and calendar effects to identify low-demand balancing needs.

## Clarifying Questions, Assumptions and Caveats

### Questions for Stakeholders Prior to Further Analysis

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><strong>Executive Team:</strong> Which renewable targets, capital budgets, return requirements, dependency tolerances and quarterly performance/risk thresholds apply?</li>
<li><strong>Strategy Manager:</strong> What demand, renewable expansion, conventional retirement and interconnector development assumptions, output projections and technology costs are available?</li>
<li><strong>Sustainability Manager:</strong> Which renewable electricity targets and emissions metrics apply, and how is progress assessed?</li>
<li><strong>System Planning Team:</strong> Which capacity adequacy, reserve and flexibility standards apply? Are dependable generation, storage, demand-side response and interconnector availability data available for peaks/low renewables?</li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><strong>Asset Manager and Operations Manager:</strong> Are plant output, capacity, maintenance, outage, fuel and curtailment data available? Which asset/technology benchmarks separate structural changes from temporary fluctuations?</li>
<li><strong>System Operations Team and Demand Forecasting Team:</strong> Are half-hourly balancing, forecast error, availability and demand-side response data available? Which seasonal monitoring thresholds apply?</li>
<li><strong>Interconnector Commercial Team and Interconnector Operations Team:</strong> Are transfer capacity, outage, price differential and allocation data available to explain the 2022 reversal and changing contributions? Which commercial/operational benchmarks apply?</li>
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
<li><strong>Generation definition:</strong> The <a href="https://www.neso.energy/data-portal/historic-generation-mix/historic_gb_generation_mix">NESO generation mix</a> includes imports and storage output; domestic generation excludes both.</li>
<li><strong>Renewable electricity definition and validation:</strong> Reconciliation found the original renewable field inconsistent with the intended classification. The revised calculation sums wind (including embedded wind), solar, hydro and biomass, excluding imports and storage; renewable energy percentage uses total generation as denominator. The 2025 result (127.81 TWh, 44.19%) aligns with NESO's <a href="https://www.neso.energy/news/britains-energy-explained-2025-review">2025 annual review</a> (44% at published precision and more than 127 TWh).</li>
<li><strong>Categories:</strong> Renewables = wind, solar, hydro and biomass; non-renewables = gas, coal and nuclear. Mixed/unclassified includes imports, storage, other sources and reconciliation differences; it is not wholly renewable or non-renewable.</li>
<li><strong>National demand and additional transmission demand:</strong> National demand excludes station consumption, pumped storage pumping and interconnector exports, and does not fully capture embedded generation meeting demand directly. Additional transmission demand = transmission system demand minus national demand, covering station load, pumped-storage pumping and interconnector exports. (<a href="https://www.neso.energy/document/380351/download#page=46">NESO demand definitions</a>).</li>
<li><strong>Comparability:</strong> Different accounting boundaries mean gaps cannot establish surplus, unmet demand, unused capacity or reliability. Full reconciliation requires consistent treatment of embedded generation, storage, imports, exports and other components.</li>
<li><strong>Interconnector scope:</strong> Nine interconnectors. Greenlink excluded: zeros in 2021–2022 and missing observations in 2023–2025 in the project data. <a href="https://www.ofgem.gov.uk/consultation/post-construction-review-greenlink-interconnector-ireland">Ofgem confirms commercial operations began in January 2025</a>; missing observations cannot be interpreted as no transfers. Totals, rankings and contribution percentages cover the nine included links only.</li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><strong>Interconnector comparability:</strong> Some links were not commercially operational throughout 2021–2025: <a href="https://www.nationalgrid.com/national-grid-powers-worlds-longest-subsea-interconnector-between-uk-and-norway">NSL</a> (October 2021), <a href="https://www.getlinkgroup.com/en/our-group/eleclink/">ElecLink</a> (May 2022) and <a href="https://www.nationalgrid.com/national-grid-announces-commercial-operations-viking-link-worlds-longest-land-and-subsea">Viking Link</a> (December 2023). Partial first years are not directly comparable with full operational years.</li>
<li><strong>Interconnector measures:</strong> Generation imports represent positive net imports; demand data give individual directional flows. These are not interchangeable. Net contribution uses aggregate net imports as the denominator; net exports reduce that denominator. Neither net nor gross energy volumes alone establish utilisation, efficiency, profitability or dependable import capacity.</li>
<li><strong>Units:</strong> Half-hourly MW × 0.5 = MWh; sum MWh ÷ 1,000,000 = TWh. Demand levels use GW. Shares use aggregated volumes, not mean half-hourly percentages.</li>
<li><strong>Time:</strong> Winter Dec–Feb; spring Mar–May; summer Jun–Aug; autumn Sep–Nov. Hourly demand uses GB local time (GMT/BST). Calendar-month length affects energy volumes.</li>
<li><strong>Generation performance:</strong> Output changes cannot establish capacity changes, capacity factors, efficiency or profitability. Possible drivers (weather, maintenance, availability, curtailment, fuel costs and dispatch) are not quantified.</li>
<li><strong>Demand variability:</strong> Minimum/peak = half-hourly observations; heatmap = monthly/hourly averages. Average hourly differences cannot establish actual ramping; seasonal complementarity cannot demonstrate simultaneous availability.</li>
<li><strong>Interpretation:</strong> Descriptive historical analysis, not causal inference or forecasting. Future adequacy, infrastructure needs and investment returns require further technical, commercial and operational evidence.</li>
</ul>

</td>
</tr>
</table>
