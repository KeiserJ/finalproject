# Do states with similar homicide rates have similar firearm mortality rates?

**To the BST260 Teaching Team, Fall 2026**

In 2024, Massachusetts and Utah recorded almost the same homicide rate
(2.2 and 2.3 deaths per 100,000 residents), yet their firearm mortality
rates were 3.8 and 13.3 per 100,000. Firearm homicides count toward both
rates. Homicides involving other methods count toward the first, and
firearm suicides count toward the second.

Firearm mortality rose nationally in 2015–2017, but the size of the
increase varied across states ([Goldstick et al.
2019](#ref-Goldstick2019)). Geography also matters for the mix of
deaths. The most rural U.S. counties had lower firearm homicide rates
and higher firearm suicide rates than the most urban counties ([Reeping
et al. 2023](#ref-Reeping2023)). Given those differences, how far apart
are firearm mortality rates among U.S. states with similar homicide
rates in the same year?

## Data and study population

I will use the National Center for Health Statistics data on [homicide
mortality](https://www.cdc.gov/nchs/state-stats/deaths/homicide.html)
and [firearm
mortality](https://www.cdc.gov/nchs/state-stats/deaths/firearms.html),
distributed with the course package as `cdcmurd` and `cdcfiremort`. Each
observation represents one of the 50 states in one calendar year. I will
use 2014–2024, the consecutive years available in both files. The
predictor is the homicide rate and the outcome is the firearm mortality
rate. Both are continuous, age-adjusted rates per 100,000 residents.

Of 550 state-years, 25 across six states lack a homicide rate. Firearm
mortality rates are available for all 550. CDC withholds rates that do
not meet its reliability standards, so states with few deaths may be
underrepresented. I will tabulate missing rates by state and year and
use the 525 complete state-years to form pairs.

## Proposed analyses

**Vignette 1. How much do homicide rates vary across states?** I will
use `cdcmurd` to plot the median and interquartile range across states
each year. For each year, I will identify all pairs of states whose
reported homicide rates differ by at most 0.5 deaths per 100,000. I will
report how many pairs qualify and which states have no close comparison.
This matters especially for states at the extremes of the distribution.

**Vignette 2. How far apart are firearm mortality rates within those
pairs?** I will join the two files by state and year. For each
qualifying pair, I will calculate the absolute difference in firearm
mortality and summarize these gaps by their median and interquartile
range each year. As a benchmark, I will also calculate the median gap
across all pairs with complete data in that year. The benchmark gives a
typical gap for two states selected without regard to homicide rate. I
will plot both medians over time and repeat the calculation with a wider
homicide-rate margin of 1.0 per 100,000.

Calendar year and region are the two factors I will account for by
design. Same-year comparisons hold the national time period constant.
Because states in the same region may share patterns of urbanization and
firearm ownership that relate to both rates, I will repeat both
calculations using only pairs from the same U.S. Census region. Each
pair counts once in an annual summary, so states with many close
comparisons contribute more often. The gaps describe these pairs.
Determining how much of a gap is attributable to firearm suicide would
require deaths classified jointly by intent and method.

## References

Goldstick, Jason E., April Zeoli, Christina Mair, and Rebecca M.
Cunningham. 2019. “US Firearm-Related Mortality: National, State, and
Population Trends, 1999–2017.” *Health Affairs* 38 (10): 1646–52.
<https://doi.org/10.1377/hlthaff.2019.00258>.

Reeping, Paul M., Allison Mak, Charles C. Branas, Ariana N. Gobaud, and
Michael L. Nance. 2023. “Firearm Death Rates in Rural Vs Urban US
Counties.” *JAMA Surgery* 158 (7): 771–72.
<https://doi.org/10.1001/jamasurg.2023.0265>.
