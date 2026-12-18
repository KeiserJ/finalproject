# Align state mortality rates from the two NCHS tables

Keep the 50 states. Preserve missing rates and flag zero homicide rates
with positive counts so the analyst can explicitly test their influence.

## Usage

``` r
mortality_rates(homicide, firearm = NULL, years = 2014:2024)
```

## Arguments

- homicide:

  The
  [cdcmurd](https://keiserj.github.io/finalproject/reference/cdcmurd.md)
  table, with two-letter state codes.

- firearm:

  Optional
  [cdcfiremort](https://keiserj.github.io/finalproject/reference/cdcfiremort.md)
  table, with full state names.

- years:

  Calendar years to include.

## Value

One row per state and year with region, homicide rate, a logical flag
named `zero_count_conflict`, and the firearm rate if supplied. Rates are
age-adjusted deaths per 100,000 residents.

## Examples

``` r
data(cdcmurd)
data(cdcfiremort)
rates <- mortality_rates(cdcmurd, cdcfiremort, 2024)
head(rates)
#>   state year region homicide zero_count_conflict firearm
#> 1    AK 2024   West      7.7               FALSE    24.4
#> 2    AL 2024  South     13.3               FALSE    23.7
#> 3    AR 2024  South      8.5               FALSE    20.6
#> 4    AZ 2024   West      6.4               FALSE    16.9
#> 5    CA 2024   West      4.5               FALSE     7.0
#> 6    CO 2024   West      5.1               FALSE    15.3
```
