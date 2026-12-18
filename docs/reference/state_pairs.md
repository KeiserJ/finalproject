# Form all distinct pairs of states within each year

A state can belong to multiple pairs. Rows missing a required rate are
omitted. Gaps are calculated in integer tenths before conversion back to
the original units to respect the precision of the source tables.

## Usage

``` r
state_pairs(rates)
```

## Arguments

- rates:

  A data frame returned by
  [`mortality_rates()`](https://keiserj.github.io/finalproject/reference/mortality_rates.md).

## Value

A data frame with year, both state codes, a same-region indicator, and
absolute gaps in homicide and (if supplied) firearm rates per 100,000.

## Examples

``` r
data(cdcmurd)
pairs <- state_pairs(mortality_rates(cdcmurd, years = 2024))
sum(pairs$homicide_gap <= 0.5)
#> [1] 122
```
