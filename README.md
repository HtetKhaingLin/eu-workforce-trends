# Employment in an ageing Europe

**EU-27 � 2014-2024 � R and Eurostat**  
Htet Khaing Lin | Economic Data Analysis, Prague University of Economics and Business

Did employment rise as Europe's population aged? Across the EU-27, the employment rate for people aged 20-64 rose from **67.6% to 75.8%**. Over the same decade, the share of residents aged 65 or older grew from **18.7% to 21.6%**.

The two measures moved together over the decade. Looking at individual years tells a different story.

![Four trends in the EU-27 showing rising employment, a growing older population, a higher dependency ratio and declining fertility](trends.png)

## What changes when we compare one year with the next?

In 2020, employment fell by 1 percentage point. In 2021, it rebounded by 1.4 points. The share of people aged 65+ increased by exactly 0.3 points in **both** years.

I compared the employment rate with each demographic indicator twice, first using the annual values and then using the change from the previous year. I used 2014-2023 throughout because the workbook has no fertility observation for 2024.

| Pearson correlation with employment | Annual values (10 years) | Annual changes (9 pairs) |
|---|---:|---:|
| Share aged 65+ | +0.970 | -0.124 |
| Old-age dependency ratio | +0.970 | -0.029 |
| Total fertility rate | -0.736 | +0.091 |

The strong correlations largely disappear when comparing annual changes. With only nine changes and rounded inputs, these estimates are sensitive to individual years. They cannot establish whether ageing affects employment. A change in births also takes years to reach the workforce.

## Why this matters for workforce planning

The employment rate measures how many people in a given age group work. To estimate how many workers are available, planners also need the size of that age group. A rising employment rate alone cannot tell us whether the number of workers grew.

## Reproduce the analysis

Download the repository and run `Rscript analysis.R` from its root. The [R script](analysis.R) checks the year sequence and missing values in the [data](eu27.csv), then regenerates the chart and [correlation table](correlations.csv). No external packages are required. Tested with R 4.6.2.

## Data and definitions

I extracted the EU-27 aggregate (2020 composition) from four Eurostat sheets in my coursework workbook. These are aggregate observations, not averages of country rates. The portfolio version adds the comparison of annual changes to the original descriptive study.

| CSV column | Definition | Eurostat |
|---|---|---|
| employment | Employed share of people aged 20-64, both sexes (%) | [TIPSLM100](https://doi.org/10.2908/TIPSLM100) |
| share65 | Residents aged 65+ as a percentage of all residents | [TPS00028](https://doi.org/10.2908/TPS00028) |
| dependency | People aged 65+ per 100 people aged 15-64 | [TPS00198](https://doi.org/10.2908/TPS00198) |
| fertility | Total fertility rate in children per woman | [TPS00199](https://doi.org/10.2908/TPS00199) |

The employment age range follows the worksheet metadata, correcting the 15-64 label in the original bibliography. The dependency ratio uses a different age range and counts people regardless of employment status. The chart retains all available observations from 2014 onward. The missing fertility value is recorded as NA. Eurostat may revise these historical series.
