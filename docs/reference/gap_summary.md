# Compare annual firearm mortality gaps under a homicide-rate margin

Compare annual firearm mortality gaps under a homicide-rate margin

## Usage

``` r
gap_summary(pairs, margin = 0.5)
```

## Arguments

- pairs:

  Output of
  [`state_pairs()`](https://keiserj.github.io/finalproject/reference/state_pairs.md)
  including firearm gaps. For a regional comparison, pass only pairs
  with `same_region` equal to TRUE.

- margin:

  Maximum absolute homicide-rate gap, inclusive, per 100,000.

## Value

A data frame with counts, medians and quartiles for matched and all
pairs in each year. A third median uses all pairs of states that have at
least one match that year. Empty sets have missing summaries.

## Examples

``` r
data(cdcmurd)
data(cdcfiremort)
pairs <- state_pairs(mortality_rates(cdcmurd, cdcfiremort, 2024))
gap_summary(pairs)
#>   year pairs close_pairs matched_median matched_q25 matched_q75 all_median
#> 1 2024  1225         122           3.25         1.3         6.9        5.9
#>   all_q25 all_q75 eligible_pairs eligible_median
#> 1     2.6     9.6           1128             5.5
gap_summary(pairs[pairs$same_region, ], margin = 1)
#>   year pairs close_pairs matched_median matched_q25 matched_q75 all_median
#> 1 2024   300          79            3.2         1.4           7        4.8
#>   all_q25 all_q75 eligible_pairs eligible_median
#> 1   2.175   7.525            238             4.1
```
