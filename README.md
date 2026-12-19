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
  - [Generation Technology Performance](#4-investigate-the-contrasting-performance-of-gas-nuclear-and-biomass-generation)
  - [Interconnector Exposure and Flow Patterns](#5-assess-exposure-to-major-interconnectors-and-changing-flow-patterns)
  - [Seasonal Operational Planning](#6-introduce-season-specific-operational-planning-windows)
- [Clarifying Questions, Assumptions and Caveats](#clarifying-questions-assumptions-and-caveats)
  - [Questions for Stakeholders Prior to Further Analysis](#questions-for-stakeholders-prior-to-further-analysis)
  - [Assumptions and Caveats](#assumptions-and-caveats)

## Project Background

This independent analysis uses NESO half-hourly data to examine Great Britain's electricity supply and demand (2021–2025). It helps leadership, energy strategy, system planning, generation and interconnector teams assess the generation mix, supply dependencies and demand patterns.

### Business Objectives

- **Evaluate electricity sector performance:** Benchmark generation, renewable electricity and national demand trends, growth and variability.
- **Assess the energy transition:** Assess category and technology shifts to guide renewable expansion and portfolio strategy.
- **Evaluate cross-border electricity flows:** Measure imports, exports and interconnector contributions to supply dependencies.
- **Support system and operational planning:** Identify seasonal/hourly demand, peaks, generation variability and supply–demand patterns.
- **Identify strategic opportunities and risks:** Assess supply dependencies and technology concentration to inform investment and infrastructure planning.

### Project Resources

- [Interactive Power BI dashboard](03_Dashboard/GB_Electricity_Dashboard.pbix)
- [Data preparation workbooks and cleaned datasets](01_Data/)
- SQL queries: [Data validation](02_SQL_Queries/01_Data_Validation.sql), [Data modelling](02_SQL_Queries/02_Data_Modelling.sql), [Data reconciliation](02_SQL_Queries/03_Data_Reconciliation.sql), [KPI validation](02_SQL_Queries/04_KPI_Validation.sql)
- [Excel supporting analysis](04_Supporting_Analysis_and_Documentation/GB_Electricity_Supporting_Analysis.xlsx)
- [Technical documentation](04_Supporting_Analysis_and_Documentation/GB_Electricity_Technical_Documentation.xlsx)
- Original NESO datasets: [Historic GB Generation Mix](https://www.neso.energy/data-portal/historic-generation-mix) and [Historic Demand Data](https://www.neso.energy/data-portal/historic-demand-data).

## North Star Metrics

Three North Star metrics measure electricity supply and demand performance:

- **Generation (TWh):** Total electricity supply, including imports and storage output.
- **Renewable Electricity (TWh):** Electricity from wind, solar, hydro and biomass.
- **National Demand (TWh):** Total national electricity demand in the selected period.

Supporting metrics: renewable energy percentage; monthly average generation and demand; source contribution; additional transmission demand; imports, exports and net imports (TWh); and minimum, average and peak demand (GW). Comparisons span time, technologies, interconnectors, seasons and hours.

## Executive Summary

In 2021–2025, generation totalled 1,419.42 TWh, renewable electricity 561.04 TWh (39.53%) and national demand 1,169.78 TWh. Stable generation masked major supply and demand shifts.

### Key Findings

- **Domestic generation weakened:** Total generation rose 1.53%; domestic generation fell 3.86% and imports in the mix rose 49.88%.
- **Renewables reshaped the mix:** Renewable output rose 32.82%; share grew from 33.78% to 44.19%. Renewables surpassed conventional generation in 2024 as wind overtook gas.
- **Growth was concentrated:** Wind and solar supplied 96.69% of renewable growth. Summer solar offset about 40% of lower wind output, but winter renewables remained 33.31% higher.
- **Net imports were concentrated:** IFA and NSL supplied 58.55% of 109.31 TWh net imports across nine links; 2022 was the exceptional net-exporting year.
- **Peaks persisted:** Annual demand fell 7.72%, peak demand just 1.10%; the annual demand range widened 9.95%.

### Key Recommendations

- **Domestic generation:** Track domestic generation separately from imports and storage to identify supply dependencies.
- **Renewable diversification:** Assess additional solar to complement weaker summer wind.
- **Capacity planning:** Retain historical peak demand benchmarks despite falling annual demand.
- **Generation portfolio:** Investigate gas and nuclear declines and biomass variability to assess supply resilience.
- **Interconnector resilience:** Test IFA/NSL disruption during winter peaks (58.55% of net imports combined).
- **Operational planning:** Prioritise winter evening peaks, seasonal troughs and morning ramping when allocating operational resources.

## Dataset Structure and ERD

NESO Historic GB Generation Mix and Historic Demand Data each contain 87,648 cleaned half-hourly observations (2021–2025).

Power Query consolidated annual demand files and cleaned both datasets. SQL Server handled validation, reconciliation and modelling. Four views feed Power BI and Excel: supply, generation sources, demand and interconnectors.

A shared date dimension filters four views through one-to-many relationships. Measures and supporting tables enable period selection, aggregation and visualisation. The documentation workbook details fields, calculations, relationships and checks.

<p align="center"><a href="assets/erd.png"><img src="assets/erd.png" alt="Simplified Power BI entity relationship diagram" width="520"></a></p>

*Power BI model: four active one-to-many date relationships, filtering from Dim_Date. Selected fields and logical data types are shown; disconnected selector tables and automatic date tables are omitted for clarity.*

## Insights Deep-Dive

### 1. Electricity Supply and Demand Trends

<p align="center"><a href="assets/kpi_summary.png"><img src="assets/kpi_summary.png" alt="Generation, renewable electricity and national demand KPIs" width="760"></a></p>

Monthly averages were 23.66 TWh for generation and 19.50 TWh for demand. The three North Star metrics show contrasting trends.

**Annual Electricity Performance (2021–2025)**

<table width="540">
<thead><tr><th align="left">Year</th><th align="right">Generation<br>(TWh)</th><th align="right">Renewable<br>(TWh)</th><th align="right">Demand<br>(TWh)</th><th align="right">Renewable<br>(%)</th></tr></thead>
<tbody>
<tr><td align="left">2021</td><td align="right">284.87</td><td align="right">96.22</td><td align="right">248.30</td><td align="right">33.78%</td></tr>
<tr><td align="left">2022</td><td align="right">289.78</td><td align="right">108.79</td><td align="right">233.21</td><td align="right">37.54%</td></tr>
<tr><td align="left">2023</td><td align="right">274.60</td><td align="right">109.11</td><td align="right">228.21</td><td align="right">39.73%</td></tr>
<tr><td align="left">2024</td><td align="right">280.94</td><td align="right">119.12</td><td align="right">230.90</td><td align="right">42.40%</td></tr>
<tr><td align="left">2025</td><td align="right">289.23</td><td align="right">127.81</td><td align="right">229.14</td><td align="right">44.19%</td></tr>
<tr><td align="left"><strong>Overall change</strong></td><td align="right"><strong>+1.53%</strong></td><td align="right"><strong>+32.82%</strong></td><td align="right"><strong>−7.72%</strong></td><td align="right"><strong>+10.41 pp</strong></td></tr>
</tbody>
</table>

_Supporting Analysis: SA01 – Annual Electricity Performance._

#### Generation — Recovery conceals declining domestic production

<table width="100%">
<tr>
<td width="55%" valign="top">

<a href="assets/total_generation.png"><img src="assets/total_generation.png" alt="Monthly total electricity generation" width="460"></a>

</td>
<td width="45%" valign="top">

<ul>
<li><strong>Contraction and recovery:</strong> Generation rose 1.73% (2022), fell 5.24% to 274.60 TWh (2023), then recovered 5.33% to 289.23 TWh (2025), just below the 2022 peak.</li>
<li><strong>Seasonality and extremes:</strong> January averaged 27.51 TWh, 29.18% above June (21.30 TWh). Monthly output ranged from 20.23 TWh (June 2023) to 28.46 TWh (January 2025).</li>
</ul>

</td>
</tr>
</table>

<table width="100%">
<tr>
<td width="57%" valign="top">

<strong>Domestic vs Total Generation</strong>

<table width="430">
<thead><tr><th align="left">Metric</th><th align="right">2021<br>(TWh)</th><th align="right">2025<br>(TWh)</th><th align="right">Change</th></tr></thead>
<tbody>
<tr><td align="left">Total generation</td><td align="right">284.87</td><td align="right">289.23</td><td align="right">+1.53%</td></tr>
<tr><td align="left">Domestic generation</td><td align="right">253.72</td><td align="right">243.93</td><td align="right">−3.86%</td></tr>
<tr><td align="left">Electricity imports</td><td align="right">29.35</td><td align="right">43.99</td><td align="right">+49.88%</td></tr>
<tr><td align="left">Storage output</td><td align="right">1.80</td><td align="right">1.31</td><td align="right">−27.37%</td></tr>
</tbody>
</table>

</td>
<td width="43%" valign="top">

<ul>
<li><strong>Domestic decline:</strong> Total generation rose 1.53%, but domestic output fell 3.86% and imports rose 49.88%. Domestic share fell from 89.06% to 84.34%; leadership should distinguish overall supply recovery from domestic recovery.</li>
</ul>

</td>
</tr>
</table>


_Supporting Analysis: SA02 – Domestic vs Total Electricity Generation; SA03 – Monthly Seasonality and Extremes._

#### Renewable Electricity — Sustained growth transforms the generation mix

<table width="100%">
<tr>
<td width="55%" valign="top">

<a href="assets/renewable_generation.png"><img src="assets/renewable_generation.png" alt="Monthly renewable electricity generation" width="460"></a>

</td>
<td width="45%" valign="top">

<ul>
<li><strong>Sustained expansion:</strong> Renewables rose annually from 96.22 to 127.81 TWh (+32.82%); share rose from 33.78% to 44.19% (+10.41 pp).</li>
<li><strong>Uneven growth:</strong> Annual growth: +13.06% (2022), +0.29% (2023), +9.18% (2024), +7.29% (2025). In 2023, total generation fell 5.24%; renewable share rose 2.19 pp despite minimal output growth. Assess both share and volume.</li>
</ul>

</td>
</tr>
</table>

<ul>
<li><strong>Seasonality and extremes:</strong> December averaged 11.37 TWh, 45.37% above July (7.82 TWh). Monthly output ranged from 5.87 TWh (July 2021) to 13.05 TWh (December 2025).</li>
</ul>

_Supporting Analysis: SA01 – Annual Electricity Performance; SA03 – Monthly Seasonality and Extremes._

Energy strategy and system planning teams should assess diversification and flexibility to address the seasonal gap.

#### National Demand — Contraction followed by stabilisation

<table width="100%">
<tr>
<td width="55%" valign="top">

<a href="assets/national_demand.png"><img src="assets/national_demand.png" alt="Monthly national electricity demand" width="460"></a>

</td>
<td width="45%" valign="top">

<ul>
<li><strong>Contraction and stabilisation:</strong> Demand fell 8.09%, from 248.30 TWh (2021) to 228.21 TWh (2023), rose 1.18% (2024), then fell 0.76% (2025). It ended 0.41% above 2023 and 7.72% below 2021.</li>
<li><strong>Seasonality and extremes:</strong> January averaged 24.16 TWh, 46.89% above June (16.45 TWh). Monthly demand ranged from 15.73 TWh (June 2025) to 25.13 TWh (January 2021).</li>
</ul>

</td>
</tr>
</table>

<table width="100%">
<tr>
<td width="57%" valign="top">

<strong>Annual National Demand and Peak Demand</strong>

<table width="430">
<thead><tr><th align="left">Year</th><th align="right">Demand<br>(TWh)</th><th align="right">YoY Change</th><th align="right">Peak Demand<br>(GW)</th></tr></thead>
<tbody>
<tr><td align="left">2021</td><td align="right">248.30</td><td align="right">—</td><td align="right">46.43</td></tr>
<tr><td align="left">2022</td><td align="right">233.21</td><td align="right">−6.08%</td><td align="right">46.15</td></tr>
<tr><td align="left">2023</td><td align="right">228.21</td><td align="right">−2.14%</td><td align="right">44.11</td></tr>
<tr><td align="left">2024</td><td align="right">230.90</td><td align="right">+1.18%</td><td align="right">45.20</td></tr>
<tr><td align="left">2025</td><td align="right">229.14</td><td align="right">−0.76%</td><td align="right">45.92</td></tr>
<tr><td align="left"><strong>Overall change</strong></td><td align="right"><strong>−7.72%</strong></td><td align="right">—</td><td align="right"><strong>−1.10%</strong></td></tr>
</tbody>
</table>

</td>
<td width="43%" valign="top">

<ul>
<li><strong>Persistent peaks:</strong> Peak demand fell just 1.10%, from 46.43 to 45.92 GW, despite annual demand falling 7.72%. System planners should assess peak capacity separately.</li>
</ul>

</td>
</tr>
</table>


_Supporting Analysis: SA01 – Annual Electricity Performance; SA03 – Monthly Seasonality and Extremes; SA11 – Annual Electricity Demand Levels._

### 2. Electricity Generation Mix

Stable total generation masked a shift from conventional sources towards renewables and imports.

#### Annual Electricity Mix by Source — Wind overtakes gas as the leading source

<table width="100%">
<tr>
<td width="55%" valign="top">

<a href="assets/generation_mix_by_source.png"><img src="assets/generation_mix_by_source.png" alt="Annual electricity mix by source" width="460"></a>

</td>
<td width="45%" valign="top">

<ul>
<li><strong>Leading sources:</strong> Gas supplied 455.15 TWh (32.07%), wind 386.84 TWh (27.25%) and nuclear 198.96 TWh (14.02%): 73.34% combined.</li>
<li><strong>Gas decline:</strong> Gas fell from 111.25 TWh (2022 peak) to 72.62 TWh (2024). Despite a 6.46% recovery in 2025, output remained 27.94% below 2021; share fell from 37.66% to 26.73%.</li></ul>

</td>
</tr>
</table>

- **Wind overtakes gas:** Wind rose annually from 62.17 to 85.85 TWh (+38.07%), overtaking gas in 2024 and reaching 29.68% of generation in 2025.
- **Declining nuclear and coal generation:** Nuclear output fell 21.34% and coal fell from 4.97 TWh to effectively zero following closure of Ratcliffe-on-Soar, Britain's last coal-fired power station, on 30 September 2024. Their combined share fell from 16.99% to 11.81%. ([DESNZ, Energy Trends, March 2026](https://assets.publishing.service.gov.uk/media/69cd13235cf899414a0bc616/Energy_Trends_March_2026.pdf#page=5)).
- **Import growth:** Imports rose 49.88%, from 29.35 to 43.99 TWh; share grew from 10.30% to 15.21%. Imports overtook nuclear in 2024 to rank third.
- **Solar growth:** Solar led renewable percentage growth (+58.25%); wind led absolute growth. Portfolio managers should assess both.

**Generation Source Performance (2021–2025)**

<table width="540">
<thead><tr><th align="left">Source</th><th align="right">2021<br>(TWh)</th><th align="right">2025<br>(TWh)</th><th align="right">Change<br>(TWh)</th><th align="right">Change<br>(%)</th></tr></thead>
<tbody>
<tr><td align="left">Gas</td><td align="right">107.27</td><td align="right">77.31</td><td align="right">−29.97</td><td align="right">−27.94%</td></tr>
<tr><td align="left">Wind</td><td align="right">62.17</td><td align="right">85.85</td><td align="right">+23.67</td><td align="right">+38.07%</td></tr>
<tr><td align="left">Nuclear</td><td align="right">43.42</td><td align="right">34.15</td><td align="right">−9.26</td><td align="right">−21.34%</td></tr>
<tr><td align="left">Imports</td><td align="right">29.35</td><td align="right">43.99</td><td align="right">+14.64</td><td align="right">+49.88%</td></tr>
<tr><td align="left">Biomass</td><td align="right">19.02</td><td align="right">19.93</td><td align="right">+0.92</td><td align="right">+4.81%</td></tr>
<tr><td align="left">Solar</td><td align="right">11.79</td><td align="right">18.66</td><td align="right">+6.87</td><td align="right">+58.25%</td></tr>
<tr><td align="left">Coal</td><td align="right">4.97</td><td align="right">0.00</td><td align="right">−4.97</td><td align="right">−100.00%</td></tr>
<tr><td align="left">Hydro</td><td align="right">3.24</td><td align="right">3.37</td><td align="right">+0.13</td><td align="right">+3.98%</td></tr>
<tr><td align="left">Storage</td><td align="right">1.80</td><td align="right">1.31</td><td align="right">−0.49</td><td align="right">−27.37%</td></tr>
<tr><td align="left">Other</td><td align="right">1.83</td><td align="right">4.67</td><td align="right">+2.84</td><td align="right">+154.75%</td></tr>
<tr><td align="left"><strong>Total</strong></td><td align="right"><strong>284.87</strong></td><td align="right"><strong>289.23</strong></td><td align="right"><strong>+4.36</strong></td><td align="right"><strong>+1.53%</strong></td></tr>
</tbody>
</table>

_Supporting Analysis: SA05 – Generation Source Performance._

_Note: The 2025 coal value (0.00 TWh) and change (−100.00%) are rounded; actual output was 0.000123 TWh (123 MWh)._

Generation rose just 4.36 TWh as renewable and import growth offset conventional declines.

#### Annual Electricity Mix by Generation Category — Renewables surpass conventional generation

<table width="100%">
<tr>
<td width="55%" valign="top">

<a href="assets/generation_mix_by_category.png"><img src="assets/generation_mix_by_category.png" alt="Annual electricity mix by generation category" width="460"></a>

</td>
<td width="45%" valign="top">

<ul>
<li><strong>Conventional share:</strong> Gas, coal and nuclear fell from 54.64% to 38.54% of generation (−16.11 pp).</li>
<li><strong>Renewable transition:</strong> Renewables overtook conventional generation in 2024 (42.40% vs 40.06%); the 2025 gap reached 5.65 pp.</li></ul>

</td>
</tr>
</table>

- **Conventional decline:** Non-renewables fell 44.20 TWh (−28.40%); gas accounted for 67.79% of the decline.
- **Partial offset:** Renewable growth of 31.58 TWh offset 71.45% of the conventional decline; mixed/unclassified growth offset the remainder.
- **Mixed/unclassified growth:** Output rose from 32.98 to 49.96 TWh; share rose from 11.58% to 17.27%. Imports drove about 86% of growth.

**Annual Generation Category Contribution (%)**

<table width="460">
<thead><tr><th align="left">Year</th><th align="right">Renewable</th><th align="right">Non-Renewable</th><th align="right">Mixed/Unclassified</th></tr></thead>
<tbody>
<tr><td align="left">2021</td><td align="right">33.78%</td><td align="right">54.64%</td><td align="right">11.58%</td></tr>
<tr><td align="left">2022</td><td align="right">37.54%</td><td align="right">55.30%</td><td align="right">7.16%</td></tr>
<tr><td align="left">2023</td><td align="right">39.73%</td><td align="right">46.53%</td><td align="right">13.74%</td></tr>
<tr><td align="left">2024</td><td align="right">42.40%</td><td align="right">40.06%</td><td align="right">17.53%</td></tr>
<tr><td align="left">2025</td><td align="right">44.19%</td><td align="right">38.54%</td><td align="right">17.27%</td></tr>
<tr><td align="left"><strong>Change (pp)</strong></td><td align="right"><strong>+10.41</strong></td><td align="right"><strong>−16.11</strong></td><td align="right"><strong>+5.70</strong></td></tr>
</tbody>
</table>

**Generation Category Performance (2021–2025)**

<table width="540">
<thead><tr><th align="left">Category</th><th align="right">2021<br>(TWh)</th><th align="right">2025<br>(TWh)</th><th align="right">Change<br>(TWh)</th><th align="right">Change<br>(%)</th></tr></thead>
<tbody>
<tr><td align="left">Renewable</td><td align="right">96.22</td><td align="right">127.81</td><td align="right">+31.58</td><td align="right">+32.82%</td></tr>
<tr><td align="left">Non-Renewable</td><td align="right">155.66</td><td align="right">111.46</td><td align="right">−44.20</td><td align="right">−28.40%</td></tr>
<tr><td align="left">Mixed/Unclassified</td><td align="right">32.98</td><td align="right">49.96</td><td align="right">+16.98</td><td align="right">+51.48%</td></tr>
<tr><td align="left"><strong>Total</strong></td><td align="right"><strong>284.87</strong></td><td align="right"><strong>289.23</strong></td><td align="right"><strong>+4.36</strong></td><td align="right"><strong>+1.53%</strong></td></tr>
</tbody>
</table>

_Supporting Analysis: SA06 – Generation Category Performance._

System planners and energy strategy managers should assess renewables alongside conventional generation, storage, flexibility and interconnector availability. Annual volumes cannot establish dependable peak capacity.

### 3. Renewable Electricity Performance

#### Renewable Electricity Generation by Source — Growth remains concentrated in wind and solar

<table width="100%">
<tr>
<td width="55%" valign="top">

<a href="assets/renewable_generation_by_source.png"><img src="assets/renewable_generation_by_source.png" alt="Renewable electricity generation by source" width="460"></a>

</td>
<td width="45%" valign="top">

<ul>
<li><strong>Concentration:</strong> Wind supplied 386.84 TWh (68.95%) of renewables, then biomass (15.35%), solar (12.72%) and hydro (2.99%). Wind and solar supplied 81.67% combined.</li>
<li><strong>Wind-led expansion:</strong> Wind supplied 23.67 TWh (74.95%) of net renewable growth. Its renewable share peaked at 72.36% in 2023, then fell to 67.17% in 2025 despite rising output.</li></ul>

</td>
</tr>
</table>

- **Solar acceleration:** Solar rose 58.25%; about two-thirds of growth occurred in 2024–2025. Its renewable share rose from 12.26% to 14.60%.
- **Biomass variability:** Biomass fell 29.76% (2021–2023), then recovered 49.22% to 19.93 TWh in 2025. Share fell from 19.76% to 15.60%; investigate availability, maintenance and fuel supply.
- **Hydro:** The smallest renewable source grew 3.98%, but its share fell from 3.36% to 2.63%.

**Contribution to Renewable Electricity Growth (2021–2025)**

<table width="620">
<thead><tr><th align="left">Source</th><th align="right">Total<br>(TWh)</th><th align="right">Renewable share<br>(%)</th><th align="right">Growth<br>(TWh)</th><th align="right">Growth<br>(%)</th><th align="right">Growth share<br>(%)</th></tr></thead>
<tbody>
<tr><td align="left">Wind</td><td align="right">386.84</td><td align="right">68.95%</td><td align="right">+23.67</td><td align="right">+38.07%</td><td align="right">74.95%</td></tr>
<tr><td align="left">Solar</td><td align="right">71.34</td><td align="right">12.72%</td><td align="right">+6.87</td><td align="right">+58.25%</td><td align="right">21.75%</td></tr>
<tr><td align="left">Biomass</td><td align="right">86.10</td><td align="right">15.35%</td><td align="right">+0.92</td><td align="right">+4.81%</td><td align="right">2.90%</td></tr>
<tr><td align="left">Hydro</td><td align="right">16.76</td><td align="right">2.99%</td><td align="right">+0.13</td><td align="right">+3.98%</td><td align="right">0.41%</td></tr>
<tr><td align="left"><strong>Total</strong></td><td align="right"><strong>561.04</strong></td><td align="right"><strong>100.00%</strong></td><td align="right"><strong>+31.58</strong></td><td align="right"><strong>+32.82%</strong></td><td align="right"><strong>100.00%</strong></td></tr>
</tbody>
</table>

_Supporting Analysis: SA07 – Renewable Electricity Generation._

Wind and solar drove 96.69% of net renewable growth; portfolio managers should assess this concentration when diversifying.

#### Seasonal Renewable Generation — Solar partially offsets lower summer wind output

- **Wind:** Winter output averaged 8.36 TWh/month, 78.61% above summer (4.68 TWh); December averaged 9.08 TWh and July 4.31 TWh.
- **Solar:** Summer averaged 1.88 TWh/month vs 0.42 TWh in winter; June peaked at 2.05 TWh and December fell to 0.27 TWh.
- **Complementarity:** Higher summer solar (1.46 TWh/month) offset about 40% of lower wind output (3.68 TWh/month).
- **Seasonal imbalance:** Winter renewables averaged 10.75 TWh/month, 33.31% above summer (8.06 TWh). Solar only partly offset lower wind, hydro and biomass.
- **Wind variability:** Monthly output ranged from 2.54 TWh (July 2021) to 10.37 TWh (December 2023); investigate weather, capacity, availability and curtailment.

**Average Monthly Renewable Generation by Season (2021–2025)**

<table width="540">
<thead><tr><th align="left">Source</th><th align="right">Winter<br>(TWh)</th><th align="right">Spring<br>(TWh)</th><th align="right">Summer<br>(TWh)</th><th align="right">Autumn<br>(TWh)</th></tr></thead>
<tbody>
<tr><td align="left">Wind</td><td align="right">8.36</td><td align="right">5.68</td><td align="right">4.68</td><td align="right">7.08</td></tr>
<tr><td align="left">Solar</td><td align="right">0.42</td><td align="right">1.60</td><td align="right">1.88</td><td align="right">0.86</td></tr>
<tr><td align="left">Biomass</td><td align="right">1.57</td><td align="right">1.34</td><td align="right">1.34</td><td align="right">1.49</td></tr>
<tr><td align="left">Hydro</td><td align="right">0.40</td><td align="right">0.24</td><td align="right">0.17</td><td align="right">0.31</td></tr>
<tr><td align="left"><strong>Total</strong></td><td align="right"><strong>10.75</strong></td><td align="right"><strong>8.86</strong></td><td align="right"><strong>8.06</strong></td><td align="right"><strong>9.73</strong></td></tr>
</tbody>
</table>

_Supporting Analysis: SA07 – Average Monthly Renewable Generation by Season._

_Each seasonal average covers 15 calendar months; see Assumptions and Caveats for definitions._

Seasonal complementarity supports diversification but cannot prove solar availability during low wind. System planners should assess simultaneous half-hourly supply, demand and flexibility, including storage and interconnectors.

### 4. Electricity Supply and Interconnector Flows

#### Electricity Generation vs Demand — Widening difference between generation and demand

<table width="100%">
<tr>
<td width="55%" valign="top">

<a href="assets/generation_vs_demand.png"><img src="assets/generation_vs_demand.png" alt="Electricity generation versus national and additional transmission demand" width="460"></a>

</td>
<td width="45%" valign="top">

<ul>
<li><strong>Aligned seasonality:</strong> Generation and national demand generally rose in winter and fell in summer, providing planning benchmarks.</li>
<li><strong>Additional transmission demand:</strong> National demand totalled 1,169.78 TWh; additional transmission demand was 92.69 TWh (7.34% of transmission system demand).</li></ul>

</td>
</tr>
</table>

- **Changing composition:** National demand fell 7.72%, but transmission system demand fell just 3.55% as additional demand rose from 11.11 to 21.07 TWh.
- **Exceptional 2022:** Additional demand peaked at 27.13 TWh (10.42% of transmission system demand), coinciding with net exports. Investigate without assuming causation.
- **Widening difference:** Generation minus transmission system demand rose annually from 25.45 to 39.02 TWh; monthly averages rose from 2.12 to 3.25 TWh (five-year average 2.62 TWh).

**Annual Generation and Demand Comparison (TWh)**

_TSD = transmission system demand._

<table width="620">
<thead><tr><th align="left">Year</th><th align="right">Generation</th><th align="right">National Demand</th><th align="right">Additional TSD</th><th align="right">TSD</th><th align="right">Difference</th></tr></thead>
<tbody>
<tr><td align="left">2021</td><td align="right">284.87</td><td align="right">248.30</td><td align="right">11.11</td><td align="right">259.41</td><td align="right">25.45</td></tr>
<tr><td align="left">2022</td><td align="right">289.78</td><td align="right">233.21</td><td align="right">27.13</td><td align="right">260.35</td><td align="right">29.44</td></tr>
<tr><td align="left">2023</td><td align="right">274.60</td><td align="right">228.21</td><td align="right">16.28</td><td align="right">244.49</td><td align="right">30.11</td></tr>
<tr><td align="left">2024</td><td align="right">280.94</td><td align="right">230.90</td><td align="right">17.09</td><td align="right">248.00</td><td align="right">32.94</td></tr>
<tr><td align="left">2025</td><td align="right">289.23</td><td align="right">229.14</td><td align="right">21.07</td><td align="right">250.21</td><td align="right">39.02</td></tr>
<tr><td align="left"><strong>Total</strong></td><td align="right"><strong>1,419.42</strong></td><td align="right"><strong>1,169.78</strong></td><td align="right"><strong>92.69</strong></td><td align="right"><strong>1,262.47</strong></td><td align="right"><strong>156.96</strong></td></tr>
</tbody>
</table>

_Supporting Analysis: SA04 – Electricity Generation vs Demand._

Different accounting boundaries preclude treating the difference as surplus, unused capacity or oversupply. Monthly totals cannot establish half-hourly adequacy.

#### Electricity Imports and Exports by Interconnector — Increasing but concentrated net imports

<p align="center"><a href="assets/interconnector_flows.png"><img src="assets/interconnector_flows.png" alt="Electricity imports and exports by interconnector" width="560"></a></p>

Scope: Nine interconnectors; Greenlink lacked usable flow data (see caveats).

#### Overall Interconnector Performance

<table width="100%">
<tr>
<td width="58%" valign="top">

<strong>Annual Interconnector Flows (2021–2025)</strong>

<table width="465">
<thead><tr><th align="left">Year</th><th align="right">Gross Imports<br>(TWh)</th><th align="right">Gross Exports<br>(TWh)</th><th align="right">Net Imports<br>(TWh)</th></tr></thead>
<tbody>
<tr><td align="left">2021</td><td align="right">29.27</td><td align="right">4.41</td><td align="right">+24.85</td></tr>
<tr><td align="left">2022</td><td align="right">16.24</td><td align="right">20.45</td><td align="right">−4.20</td></tr>
<tr><td align="left">2023</td><td align="right">33.54</td><td align="right">10.13</td><td align="right">+23.41</td></tr>
<tr><td align="left">2024</td><td align="right">43.91</td><td align="right">10.61</td><td align="right">+33.30</td></tr>
<tr><td align="left">2025</td><td align="right">43.66</td><td align="right">11.71</td><td align="right">+31.95</td></tr>
<tr><td align="left"><strong>Total</strong></td><td align="right"><strong>166.62</strong></td><td align="right"><strong>57.31</strong></td><td align="right"><strong>+109.31</strong></td></tr>
</tbody>
</table>

</td>
<td width="42%" valign="top">

<ul>
<li><strong>Net importing position:</strong> Imports: 166.62 TWh; exports: 57.31 TWh; net imports: 109.31 TWh.</li>
<li><strong>Rising net imports:</strong> Annual net imports rose 28.58%, from 24.85 to 31.95 TWh, after peaking at 33.30 TWh in 2024.</li>
<li><strong>2022 reversal:</strong> Net exports reached 4.20 TWh; gross exports were 20.45 TWh (35.68% of five-year exports). This bidirectional reversal warrants commercial review of price differentials, availability and market conditions.</li>
<li><strong>Import recovery:</strong> Gross imports recovered from 16.24 TWh (2022) to 43.91 TWh (2024). In 2025, imports fell 0.57%, exports rose 10.34% and net imports fell 1.35 TWh.</li></ul>

</td>
</tr>
</table>


_Supporting Analysis: SA08 – Annual Interconnector Flows._

#### Individual Interconnector Performance

- **Concentration:** IFA (32.69 TWh) and NSL (31.31 TWh) supplied 58.55% of net imports, exposing supply to their availability.
- **NSL:** Net imports rose from 1.41 to 8.96 TWh (+7.55 TWh), the largest absolute increase.
- **ELECLINK and VIKING:** ELECLINK shifted from 3.10 TWh net exports (2022) to 5.89 TWh net imports (2025). VIKING fell from 3.66 TWh net imports (2024) to 2.54 TWh (2025).
- **NEMO and BRITNED:** NEMO net imports fell from 6.86 to 1.99 TWh; BRITNED fell 89.66%, from 4.26 to 0.44 TWh. Investigate prices, allocation, competing routes and outages.
- **Net exporters:** MOYLE and EAST_WEST alone were five-year net exporters (13.28 TWh combined). Both became net importers in 2022, then reverted from 2023.

**Annual Net Electricity Flows by Interconnector (TWh)**

<table width="670">
<thead><tr><th align="left">Interconnector</th><th align="right">2021</th><th align="right">2022</th><th align="right">2023</th><th align="right">2024</th><th align="right">2025</th><th align="right">Total</th></tr></thead>
<tbody>
<tr><td align="left">IFA</td><td align="right">9.35</td><td align="right">−3.01</td><td align="right">5.90</td><td align="right">10.11</td><td align="right">10.34</td><td align="right">32.69</td></tr>
<tr><td align="left">NSL</td><td align="right">1.41</td><td align="right">2.78</td><td align="right">8.53</td><td align="right">9.62</td><td align="right">8.96</td><td align="right">31.31</td></tr>
<tr><td align="left">NEMO</td><td align="right">6.86</td><td align="right">0.66</td><td align="right">2.99</td><td align="right">4.16</td><td align="right">1.99</td><td align="right">16.66</td></tr>
<tr><td align="left">IFA2</td><td align="right">4.32</td><td align="right">−3.88</td><td align="right">3.13</td><td align="right">4.15</td><td align="right">5.71</td><td align="right">13.44</td></tr>
<tr><td align="left">ELECLINK</td><td align="right">0.01</td><td align="right">−3.10</td><td align="right">3.84</td><td align="right">5.19</td><td align="right">5.89</td><td align="right">11.82</td></tr>
<tr><td align="left">BRITNED</td><td align="right">4.26</td><td align="right">1.45</td><td align="right">2.68</td><td align="right">1.59</td><td align="right">0.44</td><td align="right">10.42</td></tr>
<tr><td align="left">VIKING</td><td align="right">0.00</td><td align="right">0.00</td><td align="right">0.05</td><td align="right">3.66</td><td align="right">2.54</td><td align="right">6.25</td></tr>
<tr><td align="left">EAST_WEST</td><td align="right">−0.50</td><td align="right">0.61</td><td align="right">−1.68</td><td align="right">−2.68</td><td align="right">−1.68</td><td align="right">−5.93</td></tr>
<tr><td align="left">MOYLE</td><td align="right">−0.87</td><td align="right">0.28</td><td align="right">−2.03</td><td align="right">−2.50</td><td align="right">−2.23</td><td align="right">−7.35</td></tr>
<tr><td align="left"><strong>Total</strong></td><td align="right"><strong>24.85</strong></td><td align="right"><strong>−4.20</strong></td><td align="right"><strong>23.41</strong></td><td align="right"><strong>33.30</strong></td><td align="right"><strong>31.95</strong></td><td align="right"><strong>109.31</strong></td></tr>
</tbody>
</table>

_Supporting Analysis: SA09 – Annual Net Electricity Flows by Interconnector._

_Positive = net imports; negative = net exports. Totals use unrounded values._

Commercial and operations teams should compare flows with transfer capacity, outages and price differentials. Volumes alone cannot establish efficiency, utilisation or profitability.

### 5. Seasonal and Hourly Demand Patterns

#### Average Demand Level by Month and Hour — Persistent evening peaks and seasonal variation

<p align="center"><a href="assets/demand_heatmap.png"><img src="assets/demand_heatmap.png" alt="Average demand level by month and hour" width="650"></a></p>

- **Seasonal demand:** Winter averaged 31.22 GW, 36.25% above summer (22.92 GW); January averaged 32.47 GW and August 22.77 GW.
- **Evening peaks:** Every month peaked between 17:00 and 19:59. Overall hourly demand peaked at 32.71 GW (18:00), 62.52% above 20.13 GW (04:00).
- **Peak timing:** Peaks: November–January 17:00; April–September 19:00; February, March and October 18:00. Adapt operational monitoring by season.
- **Overnight troughs:** All months bottomed at 04:00. January's trough (23.27 GW) was 29.41% above August's (17.98 GW).
- **Heatmap extremes:** January 17:00 averaged 41.22 GW, 2.29 times August 04:00 (17.98 GW).

**Seasonal Electricity Demand Levels (2021–2025)**

<table width="540">
<thead><tr><th align="left">Season</th><th align="right">Average<br>(GW)</th><th align="right">Minimum<br>(GW)</th><th align="right">Peak<br>(GW)</th><th align="right">Range<br>(GW)</th></tr></thead>
<tbody>
<tr><td align="left">Winter</td><td align="right">31.22</td><td align="right">15.47</td><td align="right">46.43</td><td align="right">30.97</td></tr>
<tr><td align="left">Spring</td><td align="right">25.94</td><td align="right">12.80</td><td align="right">42.48</td><td align="right">29.67</td></tr>
<tr><td align="left">Summer</td><td align="right">22.92</td><td align="right">13.25</td><td align="right">32.84</td><td align="right">19.59</td></tr>
<tr><td align="left">Autumn</td><td align="right">26.78</td><td align="right">14.97</td><td align="right">45.68</td><td align="right">30.71</td></tr>
</tbody>
</table>

_Supporting Analysis: SA10 – Seasonal Electricity Demand Levels._

_Minimum and peak demand are individual half-hourly observations._

#### Intraday Demand Variability — Greater fluctuations during winter

<table width="100%">
<tr>
<td width="58%" valign="top">

<strong>Intraday Demand Variability by Season</strong>

<table width="465">
<thead><tr><th align="left">Season</th><th align="right">Trough<br>(GW)</th><th align="right">Peak<br>(GW)</th><th align="right">Peak Hour</th><th align="right">Range<br>(GW)</th></tr></thead>
<tbody>
<tr><td align="left">Winter</td><td align="right">22.42</td><td align="right">39.36</td><td align="right">17:00</td><td align="right">16.94</td></tr>
<tr><td align="left">Spring</td><td align="right">20.49</td><td align="right">31.61</td><td align="right">19:00</td><td align="right">11.12</td></tr>
<tr><td align="left">Summer</td><td align="right">18.16</td><td align="right">27.23</td><td align="right">19:00</td><td align="right">9.08</td></tr>
<tr><td align="left">Autumn</td><td align="right">19.47</td><td align="right">33.54</td><td align="right">18:00</td><td align="right">14.07</td></tr>
</tbody>
</table>

</td>
<td width="42%" valign="top">

<ul>
<li><strong>Winter variability:</strong> Winter averaged 22.42 GW at 04:00 and 39.36 GW at 17:00: a 16.94 GW range, about 87% greater than summer's 9.08 GW.</li>
<li><strong>Morning rise:</strong> Winter demand rose from 23.20 GW (05:00) to 33.12 GW (08:00), +42.73%. Operations managers should monitor availability and balancing.</li>
<li><strong>Evening contrast:</strong> At 17:00, winter averaged 39.36 GW vs summer's 26.05 GW (13.32 GW difference).</li></ul>

</td>
</tr>
</table>


_Source: Half-hourly demand records within the Demand_Levels worksheet. Values represent average hourly demand levels._

System and portfolio planners should combine seasonal ranges with plant data to assess flexible generation and storage. Actual ramping requires consecutive half-hourly records, not average hourly differences.

#### Extreme Demand Conditions — Average patterns conceal exceptional requirements

<table width="100%">
<tr>
<td width="58%" valign="top">

<strong>Annual Electricity Demand Levels (2021–2025)</strong>

<table width="465">
<thead><tr><th align="left">Year</th><th align="right">Minimum<br>(GW)</th><th align="right">Average<br>(GW)</th><th align="right">Peak<br>(GW)</th><th align="right">Range<br>(GW)</th></tr></thead>
<tbody>
<tr><td align="left">2021</td><td align="right">16.31</td><td align="right">28.35</td><td align="right">46.43</td><td align="right">30.12</td></tr>
<tr><td align="left">2022</td><td align="right">14.88</td><td align="right">26.62</td><td align="right">46.15</td><td align="right">31.27</td></tr>
<tr><td align="left">2023</td><td align="right">13.60</td><td align="right">26.05</td><td align="right">44.11</td><td align="right">30.51</td></tr>
<tr><td align="left">2024</td><td align="right">15.07</td><td align="right">26.29</td><td align="right">45.20</td><td align="right">30.13</td></tr>
<tr><td align="left">2025</td><td align="right">12.80</td><td align="right">26.16</td><td align="right">45.92</td><td align="right">33.12</td></tr>
<tr><td align="left"><strong>Overall change</strong></td><td align="right"><strong>−21.50%</strong></td><td align="right"><strong>−7.71%</strong></td><td align="right"><strong>−1.10%</strong></td><td align="right"><strong>+9.95%</strong></td></tr>
</tbody>
</table>

</td>
<td width="42%" valign="top">

<ul>
<li><strong>Maximum:</strong> 46.43 GW on 7 January 2021 at 17:00, consistent with winter evening peaks.</li>
<li><strong>Minimum:</strong> 12.80 GW on 25 May 2025 at 14:30: an exceptional daytime rather than typical overnight trough.</li>
<li><strong>Wider demand range:</strong> Average demand fell 7.71%, minimum 21.50% and peak just 1.10%; annual range widened 9.95%, from 30.12 to 33.12 GW.</li>
<li><strong>Persistent peaks:</strong> All five annual peaks occurred on winter evenings. Peak demand fell to 44.11 GW in 2023, then recovered to 45.92 GW in 2025.</li></ul>

</td>
</tr>
</table>


_Supporting Analysis: SA11 – Annual Electricity Demand Levels._

_Times use GB local time, including daylight saving._

Operational and system planners should investigate balancing at peaks and troughs. Test embedded solar, weather and calendar effects before attributing the daytime minimum. Annual demand alone cannot establish infrastructure needs.

## Recommendations

### 1. Distinguish domestic generation performance from overall supply growth

- Leadership: track domestic generation and import contribution quarterly; benchmark domestic share against 89.06% (2021) and 84.34% (2025).
- Model 10%, 20% and 30% reductions in 2025 gross interconnector imports to quantify alternative supply needs.

### 2. Evaluate solar expansion as a complement to wind generation

- Energy strategy managers: assess additional solar in June–August, when wind is typically weaker.
- Portfolio managers: compare wind-to-solar mixes using half-hourly output, installed capacity and development costs to assess variability reductions.
- Energy strategy managers: monitor winter–summer renewable output gaps against 2.69 TWh/month.

### 3. Investigate persistent peak demand before revising capacity requirements

- System planners: retain 46.43 GW as a historical stress-test benchmark alongside updated peak forecasts.
- Assess half-hourly supply in December–February, 16:00–20:00, using demand, renewables, conventional availability and interconnector flows.
- Assess storage, flexible generation and demand-side response against requirements; avoid proportionate capacity cuts based solely on annual demand.

### 4. Investigate the contrasting performance of gas, nuclear and biomass generation

- Generation operations managers: examine the 2022–2024 gas decline against dispatch, availability, maintenance and capacity reductions.
- Compare nuclear output with retirement dates and planned/unplanned outages to distinguish permanent and temporary constraints.
- Investigate biomass contraction (2021–2023) and recovery (2023–2025) using plant-level output, fuel availability and operating records.
- Portfolio managers: distinguish structural decline from temporary fluctuations in technology reviews to guide maintenance, intervention and long-term decisions.

### 5. Assess exposure to major interconnectors and changing flow patterns

- System planners: test individual and simultaneous IFA/NSL unavailability during winter evening peaks to estimate alternative supply needs.
- Commercial and operations teams: investigate NEMO/BRITNED declines against price differentials, transfer capacity, outages and allocation.
- Investigate market and operational causes of 2022 net exports.
- Review each link's gross imports, exports, net flow and direction on a rolling 12-month basis to separate commercial changes from infrastructure constraints.

### 6. Introduce season-specific operational planning windows

- Operations managers: monitor winter peaks (16:00–19:00) and summer peaks (18:00–20:00); validate against updated forecasts.
- Quantify ramp magnitude and speed using consecutive half-hourly data during winter 05:00–08:00.
- Generation operations managers: coordinate maintenance and availability around winter peaks.
- Investigate the 12.80 GW daytime minimum (25 May 2025) against embedded solar, weather and calendar effects to identify low-demand balancing needs.

## Clarifying Questions, Assumptions and Caveats

### Questions for Stakeholders Prior to Further Analysis

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><strong>Senior Leadership:</strong> Which renewable targets, capital budgets, return requirements, dependency tolerances and quarterly performance/risk thresholds apply?</li>
<li><strong>Energy Strategy Managers:</strong> What demand, renewable expansion, conventional retirement and interconnector development assumptions, output projections and technology costs are available?</li>
<li><strong>System Planners:</strong> Which capacity adequacy, reserve and flexibility standards apply? Are dependable generation, storage, demand-side response and interconnector availability data available for peaks/low renewables?</li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><strong>Generation Portfolio and Operations Managers:</strong> Are plant output, capacity, maintenance, outage, fuel and curtailment data available? Which asset/technology benchmarks separate structural changes from temporary fluctuations?</li>
<li><strong>System Operations Managers:</strong> Are half-hourly balancing, forecast error, availability and demand-side response data available? Which seasonal monitoring thresholds apply?</li>
<li><strong>Interconnector Commercial and Operations Teams:</strong> Are transfer capacity, outage, price differential and allocation data available to explain the 2022 reversal and changing contributions? Which commercial/operational benchmarks apply?</li>
</ul>

</td>
</tr>
</table>


### Assumptions and Caveats

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><strong>Scope:</strong> Great Britain, 1 January 2021–31 December 2025; 87,648 half-hourly observations per cleaned dataset. Northern Ireland's domestic system is excluded.</li>
<li><strong>Generation definition:</strong> Total generation includes imports and storage output; domestic generation excludes both.</li>
<li><strong>Renewable electricity definition and validation:</strong> Reconciliation found the original renewable field inconsistent with the intended classification. The revised calculation sums wind (including embedded wind), solar, hydro and biomass, excluding imports and storage; renewable energy percentage uses total generation as denominator. The 2025 result (127.81 TWh, 44.19%) aligns with NESO's <a href="https://www.neso.energy/news/britains-energy-explained-2025-review">2025 annual review</a> (44% at published precision and more than 127 TWh).</li>
<li><strong>Categories:</strong> Renewables = wind, solar, hydro and biomass; non-renewables = gas, coal and nuclear. Mixed/unclassified includes imports, storage, other sources and reconciliation differences; it is not wholly renewable or non-renewable.</li>
<li><strong>National demand and additional transmission demand:</strong> National demand excludes station consumption, pumped storage pumping and interconnector exports, and does not fully capture embedded generation meeting demand directly. Additional transmission demand = transmission system demand minus national demand. (<a href="https://www.neso.energy/document/370411/download#page=41">NESO demand definitions</a>).</li>
<li><strong>Comparability:</strong> Different accounting boundaries mean gaps cannot establish surplus, unmet demand, unused capacity or reliability. Full reconciliation requires consistent treatment of embedded generation, storage, imports, exports and other components.</li>
<li><strong>Interconnector scope:</strong> Nine interconnectors. Greenlink excluded: zeros in 2021–2022; missing observations in 2023–2025. Totals, rankings and contribution percentages cover the nine included links only.</li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><strong>Interconnector measures:</strong> Generation imports represent positive net imports; demand data give individual directional flows. These are not interchangeable. Net flows do not establish utilisation, efficiency, profitability or dependable import capacity.</li>
<li><strong>Units:</strong> Half-hourly MW × 0.5 = MWh; sum MWh ÷ 1,000,000 = TWh. Demand levels use GW. Shares use aggregated volumes, not mean half-hourly percentages.</li>
<li><strong>Time:</strong> Winter Dec–Feb; spring Mar–May; summer Jun–Aug; autumn Sep–Nov. Hourly demand uses GB local time (GMT/BST). Calendar-month length affects energy volumes.</li>
<li><strong>Generation performance:</strong> Output changes cannot establish capacity changes, capacity factors, efficiency or profitability. Possible drivers (weather, maintenance, availability, curtailment, fuel costs and dispatch) are not quantified.</li>
<li><strong>Demand variability:</strong> Minimum/peak = half-hourly observations; heatmap = monthly/hourly averages. Average hourly differences cannot establish actual ramping; seasonal complementarity cannot demonstrate simultaneous availability.</li>
<li><strong>Interpretation:</strong> Descriptive historical analysis, not causal inference or forecasting. Future adequacy, infrastructure needs and investment returns require further technical, commercial and operational evidence.</li>
</ul>

</td>
</tr>
</table>
