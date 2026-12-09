# finalproject

**Haochuan Jiang · Harvard BST 260 · Fall 2026**

## Do states with similar homicide rates have similar firearm mortality rates?

In 2024, Massachusetts and Utah had nearly identical homicide rates (2.2
and 2.3 deaths per 100,000 residents), yet their firearm mortality rates
differed by 9.5 deaths per 100,000 (3.8 and 13.3). I studied how common
gaps of this kind were across the 50 U.S. states from 2014 through 2024.
Firearm homicides contribute to both rates, while firearm suicides also
contribute to firearm mortality.

## Findings

In **all 11 years**, the median absolute difference in firearm mortality
was smaller among pairs of states with similar homicide rates than among
all available state pairs. Even among the similar pairs, the annual
median gap ranged from **3.10 to 4.60 deaths per 100,000**.

| Comparison in 2024 | State pairs | Median absolute gap in firearm deaths per 100,000 |
|----|---:|---:|
| All pairs | 1,225 | 5.90 |
| Pairs with homicide rates within 0.5 per 100,000 | 122 | 3.25 |

Among those 122 pairs, the middle half of the gaps ranged from 1.3 to
6.9 deaths per 100,000. The Massachusetts–Utah gap of 9.5 was therefore
larger than the gap for at least three quarters of comparable pairs that
year.

## Data and comparison

I used CDC age-adjusted rates for [homicide
mortality](https://www.cdc.gov/nchs/state-stats/deaths/homicide.html)
and [firearm
mortality](https://www.cdc.gov/nchs/state-stats/deaths/firearms.html).
Both rates were available for 525 of 550 state-years. Within each year,
I compared each distinct pair of states once and took the absolute
difference between their firearm mortality rates. A state can contribute
to several pairs, so the summaries describe pairs of states. These
aggregate data do not identify how much of a gap comes from firearm
suicide or other causes.

[Read the project
proposal](https://keiserj.github.io/finalproject/articles/proposal.html)
· [Reproduce the annual comparisons in
R](https://github.com/KeiserJ/finalproject/blob/main/analysis/state_pairs.R)
