# Matching U.S. states on homicide mortality, 2014–2024

In 2024, Massachusetts and Utah recorded 2.2 and 2.3 homicide deaths per
100,000 residents. These rates made Utah a natural comparison for
Massachusetts in a [study of firearm
mortality](https://keiserj.github.io/finalproject/articles/firearm-gaps.md).
Would I have chosen the same state ten years earlier?

From 2014 through 2024, Massachusetts and Utah were the only pair whose
rates stayed within 0.5 deaths per 100,000 of each other every year. I
applied the same rule to [all 50 states](#state-map) to see which states
had a close comparison and how often that comparison held up a year
later.

## Data and matching rule

I used the [National Center for Health Statistics (NCHS) homicide
data](https://www.cdc.gov/nchs/state-stats/deaths/homicide.html)
supplied in the course package as `cdcmurd`. The rates include homicides
by any method and are age-adjusted deaths per 100,000 residents. I
restricted the [source
file](https://raw.githubusercontent.com/vjcitn/2026vjc/main/Homicides_Mortality_by_State.csv)
to the 50 states and the 11 consecutive years beginning in 2014. This
excluded the District of Columbia and 2005, the only year before 2014 in
the file. Rates were available for 525 of 550 state-years.

Within each year I counted each distinct pair of states with reported
rates once. A **match** meant an absolute difference of at most **0.5
deaths per 100,000**. I set this margin in the
[proposal](https://keiserj.github.io/finalproject/articles/proposal.md)
and kept it fixed across years. The tables report rates to one decimal
place, so I compared them in integer tenths. In 2024, 22 of 122 matches
fell exactly on the boundary. The same half-point gap amounts to 25% of
a rate of 2 and 5% of a rate of 10. This definition makes absolute
differences comparable across years at the cost of allowing larger
relative differences among low-rate states.

## Interactive map of state matches

*Note.* Rates are age-adjusted homicide deaths per 100,000 residents.
The map uses [U.S. Census Bureau boundaries via U.S.
Atlas](https://github.com/topojson/us-atlas) in the Albers USA
projection. Alaska and Hawaii are shown as insets.

## Variation across states

The U.S. age-adjusted homicide rate rose from 6.0 in 2019 to 8.2 in 2021
([Curtin 2025](#ref-Curtin2025)). For the matching analysis, the spread
of state rates matters more than the national level. If every state’s
rate rose by the same amount, each pair would keep exactly the same gap.

Figure 1 gives each state equal weight. From 2014 to 2021 the
interquartile range widened from 3.35 to about 5.6 deaths per 100,000.
Over the same interval the proportion of pairs that met the 0.5
criterion fell from 15.7% to 7.7%.

![Annual state homicide rates with medians and quartiles. The median
rises from 4.7 in 2014 to 7.2 in 2022, then falls to 5.6 in 2024. The
upper tail reaches 23.7 in
2021.](homicide-matches_files/figure-html/state-distribution-1.png)

*Note.* Between 44 and 50 states contributed to each annual
distribution. Horizontal offsets separate overlapping observations. The
interquartile range describes variation across states.

Annual medians and quartiles, including the fixed set of 44 states

| Year | States | 25th | Median |  75th | Median, fixed set |
|:-----|-------:|-----:|-------:|------:|------------------:|
| 2014 |     47 | 3.05 |   4.70 |  6.40 |              5.10 |
| 2015 |     48 | 3.40 |   5.25 |  7.23 |              5.60 |
| 2016 |     45 | 3.60 |   6.30 |  7.90 |              6.30 |
| 2017 |     44 | 3.68 |   6.50 |  8.50 |              6.50 |
| 2018 |     48 | 3.18 |   5.85 |  7.55 |              6.10 |
| 2019 |     49 | 3.10 |   5.50 |  8.10 |              5.90 |
| 2020 |     49 | 4.30 |   7.00 |  9.70 |              7.40 |
| 2021 |     48 | 4.47 |   7.05 | 10.10 |              7.75 |
| 2022 |     48 | 4.17 |   7.20 |  9.45 |              7.70 |
| 2023 |     49 | 3.60 |   6.50 |  8.50 |              6.80 |
| 2024 |     50 | 3.40 |   5.60 |  7.60 |              5.90 |

Age-adjusted homicide rates across states per 100,000 residents {.table
.caption-top}

The quartiles use all reported rates for each year. The last column uses
the same 44 states in every year.

In 2024, all 50 states had reported rates, giving 1,225 possible pairs.
Of these, 122 matched. Connecticut, with a rate of 3.0, had nine
matches. Louisiana and Mississippi had the two highest rates, 15.2 and
19.7, and neither had a match. Mississippi’s closest comparison was
Louisiana, still 4.5 deaths per 100,000 away.

| Year | States | Missing | All pairs | Matched | Share | No match               |
|:-----|-------:|--------:|----------:|--------:|------:|:-----------------------|
| 2014 |     47 |       3 |     1,081 |     170 | 15.7% | None                   |
| 2015 |     48 |       2 |     1,128 |     119 | 10.5% | LA, MS, WY             |
| 2016 |     45 |       5 |       990 |     106 | 10.7% | LA                     |
| 2017 |     44 |       6 |       946 |     101 | 10.7% | LA, MO                 |
| 2018 |     48 |       2 |     1,128 |     115 | 10.2% | AL, MO, NM, RI, SC     |
| 2019 |     49 |       1 |     1,176 |     127 | 10.8% | AL, LA, MD, MS, NM     |
| 2020 |     49 |       1 |     1,176 |      90 |  7.7% | LA, ME, MS, NH         |
| 2021 |     48 |       2 |     1,128 |      87 |  7.7% | AL, LA, MS, NH, NM, SC |
| 2022 |     48 |       2 |     1,128 |      85 |  7.5% | AK, LA, MO, MS         |
| 2023 |     49 |       1 |     1,176 |     109 |  9.3% | None                   |
| 2024 |     50 |       0 |     1,225 |     122 | 10.0% | LA, MS                 |

Table 1. State pairs meeting the homicide rate criterion, 2014–2024
{.table .caption-top}

*Note.* The denominator includes all pairs with two reported rates in
the same year. The final column lists states with a reported rate but no
match. A state can appear in more than one pair.

## Persistence of matches

For each year from 2014 to 2023, I checked which matched pairs still
qualified the following year. This was an additional analysis prompted
by the Massachusetts–Utah comparison. A pair that matched in three
consecutive years contributed two transitions within that run.

There were 1,109 matched pair-years in this period. Twenty lacked a rate
for one or both states the following year. Of the remaining 1,089
observations, **490 (45.0%)** still qualified. Even when the two
reported rates were identical at the start, only 54 of 105 observations
met the criterion again. Among pairs just outside the margin, with
initial gaps of 0.6 to 1.0, 261 of 919 (28.4%) qualified the next year.

One-year follow-up by starting year

| Start | Matched | Missing next year | Observed | Still matched | Share |
|:------|--------:|------------------:|---------:|--------------:|------:|
| 2014  |     170 |                 0 |      170 |            71 | 41.8% |
| 2015  |     119 |                10 |      109 |            41 | 37.6% |
| 2016  |     106 |                 7 |       99 |            49 | 49.5% |
| 2017  |     101 |                 0 |      101 |            52 | 51.5% |
| 2018  |     115 |                 0 |      115 |            56 | 48.7% |
| 2019  |     127 |                 0 |      127 |            45 | 35.4% |
| 2020  |      90 |                 3 |       87 |            35 | 40.2% |
| 2021  |      87 |                 0 |       87 |            37 | 42.5% |
| 2022  |      85 |                 0 |       85 |            42 | 49.4% |
| 2023  |     109 |                 0 |      109 |            62 | 56.9% |

One-year persistence of state matches, by initial year {.table
.caption-top}

Across the full period, 396 distinct pairs matched at least once. Of the
1,225 possible pairs, 946 had enough data to be assessed in all 11
years. Among Massachusetts’ 13 comparison states, Utah and Idaho had the
most persistent matches (Figure 2).

![Homicide rate gaps from Massachusetts for its 13 comparison states.
Utah matched in 11 years and Idaho matched in 10. The two highlighted
gaps are Utah in 2023 at 0.5 and Idaho in 2019 at
0.6.](homicide-matches_files/figure-html/massachusetts-history-1.png)

*Note.* The sample includes all 13 states that matched Massachusetts at
least once. Outlined cells identify the largest annual differences for
Utah (2023) and Idaho (2019). NA indicates an unavailable rate. An
asterisk denotes a recorded zero rate with a positive death count.

Massachusetts and Utah had identical rates in 2014 and 2017. Their
largest gap was 0.5 in 2023. Idaho missed the cutoff only in 2019, when
its rate was 1.7 and Massachusetts recorded 2.3. Raising the cutoff by
one tenth, the smallest increment in the source table, would have put
Idaho alongside Utah in all 11 years.

## Sensitivity to missing rates

Six states accounted for all 25 missing rates. Vermont alone lacked nine
years. [NCHS](https://www.cdc.gov/nchs/state-stats/deaths/homicide.html)
cautions that small death counts can yield unstable rates. All 25
missing rates occurred with fewer than 20 deaths, although New Hampshire
had a reported rate with 18 deaths in 2024. I therefore used the
availability of the published rate to determine eligibility.

Missing rates and inconsistent zero values by state

| State | Missing | Years with missing rates | Flagged zeros |
|:---|---:|:---|:---|
| Maine | 3 | 2016, 2017, 2018 | None |
| North Dakota | 3 | 2014, 2016, 2017 | None |
| New Hampshire | 4 | 2014, 2015, 2016, 2017 | 2020, 2021 |
| Rhode Island | 1 | 2017 | 2018 |
| Vermont | 9 | 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022 | None |
| Wyoming | 5 | 2016, 2017, 2021, 2022, 2023 | 2015 |

Missing homicide rates and zero rates with positive death counts,
2014–2024 {.table .caption-top}

To assess whether changes in coverage affected the trend in Figure 1, I
repeated the annual summaries for the 44 states with rates every year.
With all available states, the median rose from 7.05 in 2021 to 7.20 in
2022. With the same 44 states, it edged down from 7.75 to 7.70. I would
therefore describe 2021–2022 as a period of high homicide mortality
across states. The precise year of the peak depends on which states
enter the calculation.

Four records showed a rate of zero alongside a positive death count. I
retained the recorded values in the main analysis and excluded them in a
sensitivity analysis. Removing them left the set of matches unchanged.
It eliminated 17 follow-up observations and raised the proportion still
matched from 45.0% to 45.7%.

## Implications for the firearm comparison

The Massachusetts–Utah comparison was unusually stable. In the full
sample, more than half of the matches with follow-up data fell outside
the margin a year later. For the [firearm
analysis](https://keiserj.github.io/finalproject/articles/firearm-gaps.md),
I therefore formed a new set of pairs each year. Carrying a match
forward would often have meant comparing states whose homicide rates had
diverged.

The choice of margin also affects which states contribute most often. In
2024, Connecticut contributed to nine firearm comparisons while
Louisiana and Mississippi contributed to none. In the second analysis I
restrict one benchmark to states with a match and then ask what changes
when each of those states counts once.

Reproduce the matching and follow-up in R

``` r

library(finalproject)
data(cdcmurd)
h <- mortality_rates(cdcmurd)
pairs <- state_pairs(h)
close <- subset(pairs, homicide_gap <= 0.5)
table(close$year)
head(sort(table(paste(close$a, close$b)), decreasing = TRUE))

# Hold the set of states constant across calendar years.
full_states <- names(which(tapply(!is.na(h$homicide), h$state, all)))
med <- function(d) with(d, tapply(homicide, year, median, na.rm = TRUE))
cbind(available = med(h), fixed = med(subset(h, state %in% full_states)))
```

``` r

transitions <- function(p) {
  later <- transform(p[c("year", "a", "b", "homicide_gap")], year = year - 1)
  names(later)[4] <- "next_gap"
  merge(subset(p, year < 2024), later, by = c("year", "a", "b"), all.x = TRUE)
}
retention <- function(p) {
  d <- subset(transitions(p), homicide_gap <= .5 & !is.na(next_gap))
  c(observed = nrow(d), retained = sum(d$next_gap <= .5),
    percent = round(100 * mean(d$next_gap <= .5), 1))
}
rbind(as_recorded = retention(pairs),
      checked = retention(state_pairs(subset(h, !zero_count_conflict))))
```

                observed retained percent
    as_recorded     1089      490    45.0
    checked         1072      490    45.7

[Next article — Firearm mortality among states with similar homicide
rates](https://keiserj.github.io/finalproject/articles/firearm-gaps.md)

## References

Curtin, Sally C. 2025. *Trends in Death Rates for Leading Methods of
Injury: United States, 2003–2023*. NCHS Data Brief No. 526. National
Center for Health Statistics. <https://doi.org/10.15620/cdc/174582>.
