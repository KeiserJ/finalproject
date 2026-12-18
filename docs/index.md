# finalproject

**Haochuan Jiang · Harvard BST 260 · Fall 2026**

## Do states with similar homicide rates have similar firearm mortality rates?

In 2024, Massachusetts and Utah had nearly identical homicide rates (2.2
and 2.3 deaths per 100,000 residents), yet their firearm mortality rates
differed by 9.5 deaths per 100,000 (3.8 and 13.3). I studied how common
gaps of this kind were across the 50 U.S. states from 2014 through 2024.
Firearm homicides contribute to both rates, while firearm suicides also
contribute to firearm mortality.

## Analyses

The [interactive
map](https://keiserj.github.io/finalproject/articles/homicide-matches.html#state-map)
shows which states met the matching criterion in each year. Select a
state, then follow a matched pair to compare firearm mortality.

1.  [Which states have similar homicide
    rates?](https://keiserj.github.io/finalproject/articles/homicide-matches.html)
    Among pairs whose homicide rates were within 0.5 per 100,000, only
    45% still met that criterion a year later when both rates were
    available.
2.  [How far apart are firearm death
    rates?](https://keiserj.github.io/finalproject/articles/firearm-gaps.html)
    In 2024, 22 pairs had the same 0.1 homicide rate difference as
    Massachusetts and Utah. Their firearm mortality gaps ranged from 0
    to 9.5 per 100,000.

## Findings

Using the 0.5 cutoff, the median absolute difference in firearm
mortality was smaller among matched pairs than among all pairs in each
of the 11 years. The matched median ranged from 3.10 to 4.60 deaths per
100,000.

| Comparison in 2024 | State pairs | Median absolute gap in firearm deaths per 100,000 |
|----|---:|---:|
| All pairs | 1,225 | 5.90 |
| Pairs with homicide rates within 0.5 per 100,000 | 122 | 3.25 |

Among those 122 pairs, the middle half of the gaps ranged from 1.3 to
6.9 deaths per 100,000. Just **9 of 122 pairs** had a gap at least as
large as the 9.5 separating Massachusetts and Utah. Of the 396 distinct
pairs that qualified at least once, Massachusetts and Utah were the only
pair to qualify every year.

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

The conclusion held when I widened the margin to 1.0, compared pairs
within Census regions, or limited the benchmark to states with a match.
Excluding four records with a zero homicide rate and a positive death
count left the matched pairs unchanged.

[Read the project
proposal](https://keiserj.github.io/finalproject/articles/proposal.html)
· [Reproduce the annual comparisons in
R](https://github.com/KeiserJ/finalproject/blob/main/analysis/state_pairs.R)

## AI tools

My use of OpenAI Codex included debugging R code and checking grammar.
