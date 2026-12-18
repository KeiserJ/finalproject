# Firearm mortality among states with similar homicide rates

Michigan and Pennsylvania differed by 0.1 homicide deaths per 100,000 in
2024. So did Massachusetts and Utah. Michigan and Pennsylvania had
identical firearm mortality rates, at 11.9 per 100,000. In Massachusetts
the rate was 3.8, compared with 13.3 in Utah.

A firearm homicide enters both mortality rates. A firearm suicide enters
only the firearm rate, while a homicide by another method enters only
the homicide rate. The relative frequency of these causes varies
geographically. In a U.S. county study, the most rural counties had
higher firearm suicide rates and lower firearm homicide rates than the
most urban counties ([Reeping et al. 2023](#ref-Reeping2023)). State
trends in firearm mortality have also varied over time ([Goldstick et
al. 2019](#ref-Goldstick2019)).

I asked whether states with similar homicide rates also tended to have
similar firearm mortality rates. To assess how representative the
[Massachusetts–Utah comparison](#pair-comparison) was, I located its
firearm mortality gap within the distribution of matched pairs each
year.

## Data and comparison groups

I linked two National Center for Health Statistics tables from the
course package, [homicide
mortality](https://www.cdc.gov/nchs/state-stats/deaths/homicide.html)
(`cdcmurd`) and [firearm
mortality](https://www.cdc.gov/nchs/state-stats/deaths/firearms.html)
(`cdcfiremort`). Both report age-adjusted deaths per 100,000 residents.
I converted the full state names in the firearm file to postal
abbreviations and checked that each state and year identified a single
record in each file. The study covered the 50 U.S. states from 2014
through 2024.

The firearm table had rates for all 550 state-years. The median across
states rose from 11.40 in 2014 to a high of 16.20 in 2021 and fell to
14.05 in 2024. The paired analysis used the 525 state-years with both
rates.

Firearm mortality across all 50 states, by year

| Year |  25th | Median |  75th |
|:-----|------:|-------:|------:|
| 2014 |  9.10 |  11.40 | 14.75 |
| 2015 |  9.65 |  11.95 | 15.12 |
| 2016 |  9.73 |  12.75 | 17.32 |
| 2017 | 11.15 |  12.85 | 17.07 |
| 2018 | 10.50 |  13.00 | 17.20 |
| 2019 | 10.48 |  12.75 | 16.40 |
| 2020 | 11.30 |  14.30 | 19.60 |
| 2021 | 12.08 |  16.20 | 20.90 |
| 2022 | 12.05 |  15.45 | 19.78 |
| 2023 | 12.07 |  14.50 | 18.58 |
| 2024 | 11.65 |  14.05 | 18.27 |

Quartiles of age-adjusted firearm mortality rates across states, per
100,000 residents {.table .caption-top}

For each pair of states I calculated the absolute difference in their
firearm mortality rates. I compared two medians each year. The first
used [pairs whose homicide rates differed by at most
0.5](https://keiserj.github.io/finalproject/articles/homicide-matches.html#state-map)
per 100,000. The second used **all pairs** with both rates available.
The benchmark includes the matched pairs. It describes the gap one would
typically observe if the choice of two states took no account of their
homicide rates.

## Firearm mortality differences in 2024

Among the 122 matched pairs, the median gap was **3.25 deaths per
100,000**, compared with **5.90** among all 1,225 pairs. The middle half
of matched gaps ranged from 1.30 to 6.90. For 41 of the 122 matches, the
gap exceeded the all-pair median.

![The 122 matched pairs in 2024 grouped by their homicide rate
difference. In the row for 0.1, Michigan–Pennsylvania have a firearm gap
of zero and Massachusetts–Utah a gap of 9.5. The benchmark median is
5.90.](firearm-gaps_files/figure-html/pair-strip-1.png)

*Note.* Each observation represents one state pair. Diamonds identify
selected comparisons. The shaded row includes the 22 pairs with a
homicide rate difference of 0.1 per 100,000. The dashed line indicates
the median absolute firearm mortality difference across all 1,225 pairs.
Vertical offsets separate overlapping observations.

Michigan–Pennsylvania and Massachusetts–Utah mark the two extremes of
the shaded row in Figure 1. Among the 22 pairs with a homicide gap of
exactly 0.1, firearm gaps ranged from 0 to 9.5, with a median of 2.70.
Two of the nine pairs with identical reported homicide rates had firearm
gaps above 10. California and Montana both recorded 4.5 homicide deaths
per 100,000, yet their firearm rates were 7.0 and 20.2.

## Interactive comparison of state pairs

Only 9 of 122 matched pairs (7.4%) had a firearm gap at least as large
as the 9.5 separating Massachusetts and Utah in 2024. The comparison
below places any selected pair within the distribution for its year and
matching rule.

*Note.* Each bar counts pairs in an interval one death per 100,000 wide.
The outlined bar contains the selected pair. The percentage uses the
exact gap for that pair, including ties.

## Annual comparisons

The median firearm gap was smaller among matched pairs in each of the 11
years (Figure 2). It ranged from 3.10 in 2015 to 4.60 in 2021.
Massachusetts and Utah matched on homicide mortality throughout this
period, but their firearm mortality gap exceeded the upper quartile of
the matched distribution every year.

![Matched pair medians are below all-pair medians in all eleven years.
The Massachusetts–Utah gap stays above the matched upper quartile in
every year, ranging from 9.1 to
11.1.](firearm-gaps_files/figure-html/annual-gaps-1.png)

*Note.* Circles denote annual medians for pairs with homicide rates
within 0.5 per 100,000. Diamonds denote medians for all pairs with
complete data, including matched pairs. Triangles trace the observed
difference between Massachusetts and Utah.

The Massachusetts–Utah gap exceeded the 90th percentile of matched gaps
in ten years. In the remaining year, 2021, the gap was 10.5 and the 90th
percentile was 11.32. This pair was unusually far apart on firearm
mortality even in years when its homicide rates agreed to the published
decimal.

Annual counts, medians and middle 50% for both groups

| Year | Matched n | Median |  Middle 50% | All n | Median |   Middle 50% |
|:-----|----------:|-------:|------------:|------:|-------:|-------------:|
| 2014 |       170 |   3.40 | 1.50 – 5.80 |  1081 |   4.30 |  2.00 – 7.10 |
| 2015 |       119 |   3.10 | 1.15 – 5.85 |  1128 |   4.80 |  2.10 – 7.90 |
| 2016 |       106 |   3.15 | 1.33 – 5.50 |   990 |   5.15 |  2.40 – 8.40 |
| 2017 |       101 |   3.60 | 1.40 – 6.00 |   946 |   5.30 |  2.70 – 9.10 |
| 2018 |       115 |   3.50 | 1.50 – 5.55 |  1128 |   5.30 |  2.58 – 8.90 |
| 2019 |       127 |   3.40 | 1.45 – 6.40 |  1176 |   5.60 |  2.30 – 9.20 |
| 2020 |        90 |   4.05 | 1.40 – 7.18 |  1176 |   6.30 | 3.00 – 10.20 |
| 2021 |        87 |   4.60 | 2.45 – 8.05 |  1128 |   6.60 | 3.00 – 11.12 |
| 2022 |        85 |   3.80 | 1.80 – 6.70 |  1128 |   6.10 | 2.80 – 10.50 |
| 2023 |       109 |   3.50 | 1.40 – 6.00 |  1176 |   5.90 | 2.90 – 10.00 |
| 2024 |       122 |   3.25 | 1.30 – 6.90 |  1225 |   5.90 |  2.60 – 9.60 |

Absolute firearm mortality differences per 100,000 residents, for
matched pairs and all pairs {.table .caption-top}

## Sensitivity to the choice of comparison

The
[proposal](https://keiserj.github.io/finalproject/articles/proposal.md)
specified two checks. First, I doubled the homicide margin to 1.0.
Second, I retained the original margin and restricted both the matched
group and the benchmark to pairs from the same Census region. The
regional analysis pooled all eligible pairs across the four regions,
using R’s `state.region` with North Central labeled Midwest.

I added two checks after examining the [coverage of homicide
rates](https://keiserj.github.io/finalproject/articles/homicide-matches.html#sensitivity-to-missing-rates).
In the first, I restricted the benchmark to all combinations of states
with at least one match that year. This excluded Louisiana and
Mississippi in 2024. In the second, I restricted both groups to the same
44 states with homicide rates in all 11 years.

| Comparison             | Matched n | Median | Benchmark n | Median |
|:-----------------------|----------:|-------:|------------:|-------:|
| Within 0.5             |       122 |   3.25 |        1225 |   5.90 |
| Within 1.0             |       230 |   3.20 |        1225 |   5.90 |
| Same region            |        38 |   3.65 |         300 |   4.80 |
| States with a match    |       122 |   3.25 |        1128 |   5.50 |
| Fixed set of 44 states |        93 |   2.70 |         946 |   5.70 |

Table 1. Median absolute differences in firearm mortality per 100,000,
2024 {.table .caption-top}

*Note.* Each row changes one aspect of the first comparison. All rows
except the second use a homicide margin of 0.5 deaths per 100,000. The
counts refer to pairs.

Widening the margin added 108 pairs in 2024 and changed the median gap
by only 0.05. Restricting pairs to the same region changed both medians.
The matched median rose from 3.25 to 3.65, while the benchmark fell from
5.90 to 4.80. The difference between the medians narrowed from 2.65 to
1.15 (Table 1).

In a separate breakdown by region, the direction of the comparison
varied. The 12 matches in the West had a median gap of 7.65 against a
regional benchmark of 7.20. The 12 matches in the South had a median gap
of 1.95 against 4.75. With so few comparisons, a single state appearing
in several pairs can have considerable influence.

Within-region comparisons in 2024

| Region    | Matched n | Median | All n | Median |
|:----------|----------:|-------:|------:|-------:|
| Midwest   |         5 |   2.00 |    66 |   2.75 |
| Northeast |         9 |   6.10 |    36 |   5.20 |
| South     |        12 |   1.95 |   120 |   4.75 |
| West      |        12 |   7.65 |    78 |   7.20 |

Median absolute differences in firearm mortality per 100,000 by Census
region {.table .caption-top}

Annual medians under the alternative specifications

| Year |  0.5 |  All |  1.0 | Region 0.5 | Region all | Eligible all | Fixed 0.5 | Fixed all |
|:-----|-----:|-----:|-----:|-----------:|-----------:|-------------:|----------:|----------:|
| 2014 | 3.40 | 4.30 | 3.30 |       2.50 |       3.10 |         4.30 |      3.25 |      4.10 |
| 2015 | 3.10 | 4.80 | 3.20 |       2.20 |       3.70 |         4.40 |      2.90 |      4.70 |
| 2016 | 3.15 | 5.15 | 3.80 |       2.00 |       3.95 |         5.00 |      3.10 |      4.90 |
| 2017 | 3.60 | 5.30 | 3.30 |       2.00 |       4.50 |         5.10 |      3.60 |      5.30 |
| 2018 | 3.50 | 5.30 | 3.80 |       3.10 |       4.30 |         4.90 |      3.40 |      5.10 |
| 2019 | 3.40 | 5.60 | 3.35 |       2.70 |       4.10 |         4.95 |      3.40 |      5.50 |
| 2020 | 4.05 | 6.30 | 3.95 |       2.20 |       4.70 |         5.90 |      3.85 |      6.00 |
| 2021 | 4.60 | 6.60 | 4.30 |       3.80 |       5.40 |         5.50 |      4.50 |      6.60 |
| 2022 | 3.80 | 6.10 | 3.40 |       2.80 |       4.85 |         5.20 |      3.30 |      5.90 |
| 2023 | 3.50 | 5.90 | 3.90 |       2.85 |       4.90 |         5.90 |      3.35 |      6.00 |
| 2024 | 3.25 | 5.90 | 3.20 |       3.65 |       4.80 |         5.50 |      2.70 |      5.70 |

Annual median absolute differences per 100,000 under alternative
matching rules {.table .caption-top}

The 0.5 and 1.0 columns share the same benchmark. Both region columns
exclude cross-region pairs. Eligible states had at least one match in
that year. The fixed set comprises 44 states and 946 possible pairs
every year.

I also excluded four state-years with zero homicide rates and positive
death counts. No matched median changed. The all-pair median fell from
4.80 to 4.70 in 2015 and from 5.30 to 5.10 in 2018.

Exploratory analysis of margins from 0.0 to 1.0

I varied the maximum homicide gap in increments of 0.1. Each column
includes all narrower gaps. At 0.1, for example, both of the top two
rows of Figure 1 qualify. The one exception to a lower matched median
occurred in 2021. The 31 pairs within 0.1 had a median gap of 6.70
against an overall median of 6.60.

| Year |   0.0 |   0.1 |   0.2 |   0.3 |   0.4 |   0.5 |   0.6 |   0.7 |   0.8 |   0.9 |   1.0 |
|:-----|------:|------:|------:|------:|------:|------:|------:|------:|------:|------:|------:|
| 2014 | -1.00 | -0.90 | -0.90 | -0.90 | -0.95 | -0.90 | -1.00 | -1.10 | -0.90 | -1.00 | -1.00 |
| 2015 | -1.20 | -2.00 | -1.85 | -1.75 | -1.80 | -1.70 | -1.60 | -1.70 | -1.80 | -1.70 | -1.60 |
| 2016 | -2.05 | -1.65 | -1.35 | -1.15 | -1.45 | -2.00 | -1.65 | -1.40 | -1.65 | -1.80 | -1.35 |
| 2017 | -2.35 | -1.70 | -1.55 | -1.80 | -1.45 | -1.70 | -2.00 | -1.95 | -1.95 | -2.00 | -2.00 |
| 2018 | -2.45 | -1.90 | -1.80 | -1.90 | -1.90 | -1.80 | -1.70 | -1.60 | -1.60 | -1.60 | -1.50 |
| 2019 | -3.10 | -2.90 | -2.60 | -2.15 | -2.35 | -2.20 | -2.20 | -2.20 | -2.15 | -2.20 | -2.25 |
| 2020 | -3.30 | -3.20 | -3.40 | -2.60 | -2.30 | -2.25 | -2.55 | -2.60 | -2.45 | -2.20 | -2.35 |
| 2021 | -1.90 |  0.10 | -0.90 | -1.90 | -1.90 | -2.00 | -2.00 | -2.10 | -2.20 | -2.20 | -2.30 |
| 2022 | -2.55 | -1.50 | -2.10 | -2.20 | -2.00 | -2.30 | -2.40 | -2.60 | -2.60 | -2.65 | -2.70 |
| 2023 | -2.85 | -2.60 | -2.25 | -2.50 | -2.40 | -2.40 | -2.10 | -1.75 | -1.95 | -1.95 | -2.00 |
| 2024 | -3.50 | -3.40 | -3.70 | -3.30 | -2.70 | -2.65 | -2.65 | -2.70 | -2.75 | -2.70 | -2.70 |

Matched minus overall median firearm mortality difference, by year and
homicide rate threshold {.table .caption-top}

Negative entries indicate a smaller median for matched pairs. Each wider
cutoff retains the pairs from the previous cutoff. The columns are
related descriptions of the same observations.

## Giving each state equal weight

In 2024, four states had only one match each and Connecticut had nine.
The pairwise median gives Connecticut more influence. To see whether the
finding extended to a typical state, I restricted the 2024 comparison to
the 48 states with at least one match. For each state, I calculated its
median firearm gap with its matches and its median gap with all 47 other
states in this group.

The median gap was smaller among matches for 32 of the 48 states, larger
for 15 and unchanged for one. Massachusetts and Utah illustrate both
possibilities. Massachusetts had a median gap of 8.40 with its five
matches and 10.10 with the full comparison group. Utah had a median of
5.65 with its six matches and 3.50 with the other 47 states.

Taking the median of the 48 state summaries gave 4.25 for matches and
5.00 for all comparisons. The ordering held in ten of the eleven years.
In 2021 it reversed, with medians of 5.00 and 4.40, respectively. In
that year the lower median for matched pairs in Figure 2 did not extend
to the median state.

Annual results with one observation per eligible state

| Year | States | Lower | Tied | Higher | Matched |  All |
|:-----|-------:|------:|-----:|-------:|--------:|-----:|
| 2014 |     47 |    32 |    1 |     14 |    3.20 | 3.85 |
| 2015 |     45 |    32 |    2 |     11 |    3.20 | 3.30 |
| 2016 |     44 |    35 |    1 |      8 |    2.90 | 4.55 |
| 2017 |     42 |    31 |    1 |     10 |    3.50 | 4.45 |
| 2018 |     43 |    31 |    1 |     11 |    3.60 | 4.45 |
| 2019 |     44 |    31 |    0 |     13 |    3.60 | 3.70 |
| 2020 |     45 |    33 |    0 |     12 |    3.90 | 4.75 |
| 2021 |     42 |    27 |    1 |     14 |    5.00 | 4.40 |
| 2022 |     44 |    31 |    0 |     13 |    3.62 | 4.55 |
| 2023 |     49 |    41 |    0 |      8 |    3.40 | 4.85 |
| 2024 |     48 |    32 |    1 |     15 |    4.25 | 5.00 |

State-specific median firearm gaps per 100,000 among states with at
least one match {.table .caption-top}

Lower, tied and higher compare each state’s median among matches with
its own benchmark. The last two columns take the median across states
separately for each group. The set of eligible states changes each year.

## Discussion and limitations

In 2024, the median firearm gap was 2.65 deaths per 100,000 smaller
among matched pairs than among all pairs. That summary offers limited
guidance when choosing a comparison for a particular state. Utah was
Massachusetts’ closest match on homicide mortality. Rhode Island was
almost as close, with a homicide gap of 0.2, yet its firearm rate
differed from Massachusetts’ by only 0.8, compared with 9.5 for Utah.

Part of the association is expected because firearm homicides enter both
measures. The state totals cannot establish how much of the
Massachusetts–Utah difference arose from firearm suicide. A useful next
step would be to obtain state rates by both intent and method and
compare firearm suicide and firearm homicide separately within the same
pairs.

These comparisons are descriptive. Pairs share states, and the same pair
can recur over time. The quartiles in Figure 2 describe variation among
the observed gaps. Treating all 1,225 pairs in 2024 as independent
observations would overstate the information in 50 state rates.

Reproduce the comparisons in R

``` r

library(finalproject)
data(cdcmurd, cdcfiremort)
rates <- mortality_rates(cdcmurd, cdcfiremort)
pairs <- state_pairs(rates)
annual <- gap_summary(pairs)
wide <- gap_summary(pairs, margin = 1)
regional <- gap_summary(subset(pairs, same_region))
checked <- gap_summary(state_pairs(subset(rates, !zero_count_conflict)))
```

``` r

# Number of years with a smaller matched median in each analysis
sapply(list(main = annual, wider = wide, regional = regional, checked = checked),
       function(s) sum(s$matched_median < s$all_median))
```

        main    wider regional  checked
          11       11       11       11 

The package function
[`gap_summary()`](https://keiserj.github.io/finalproject/reference/gap_summary.md)
also returns `eligible_median` for the benchmark restricted to states
with at least one match. Quartiles use the default linear interpolation
in R.

``` r

full_states <- names(which(tapply(!is.na(rates$homicide), rates$state, all)))
fixed <- gap_summary(state_pairs(subset(rates, state %in% full_states)))
```

``` r

# Use the same set of eligible states for the two comparisons.
state_comparisons <- function(x) {
  matched <- x$homicide_gap <= 0.5
  eligible <- union(x$a[matched], x$b[matched])
  x <- subset(x, a %in% eligible & b %in% eligible)
  do.call(rbind, lapply(eligible, function(s) {
    d <- subset(x, a == s | b == s)
    z <- d$firearm_gap[d$homicide_gap <= 0.5]
    data.frame(year = x$year[1], state = s, n = length(z),
               matched = median(z), all = median(d$firearm_gap))
  }))
}
state_gaps <- do.call(rbind, lapply(split(pairs, pairs$year), state_comparisons))
state_results <- do.call(rbind, lapply(split(state_gaps, state_gaps$year), function(d) {
    data.frame(year = d$year[1], states = nrow(d), lower = sum(d$matched < d$all),
               equal = sum(d$matched == d$all), higher = sum(d$matched > d$all),
               matched = median(d$matched), all = median(d$all))
}))
```

[First article — Matching U.S. states on homicide
mortality](https://keiserj.github.io/finalproject/articles/homicide-matches.md)

## References

Goldstick, Jason E., April Zeoli, Christina Mair, and Rebecca M.
Cunningham. 2019. “US Firearm-Related Mortality: National, State, and
Population Trends, 1999–2017.” *Health Affairs* 38 (10): 1646–52.
<https://doi.org/10.1377/hlthaff.2019.00258>.

Reeping, Paul M., Allison Mak, Charles C. Branas, Ariana N. Gobaud, and
Michael L. Nance. 2023. “Firearm Death Rates in Rural Vs Urban US
Counties.” *JAMA Surgery* 158 (7): 771–72.
<https://doi.org/10.1001/jamasurg.2023.0265>.
