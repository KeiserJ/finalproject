# Run from the repository root with Rscript analysis/state_pairs.R.
source("R/state_pairs.R")
load("data/cdcmurd.rda")
load("data/cdcfiremort.rda")
states <- mortality_rates(cdcmurd, cdcfiremort)
pairs <- state_pairs(states)
annual <- gap_summary(pairs)
wide <- gap_summary(pairs, margin = 1)
regional <- gap_summary(subset(pairs, same_region))
checked <- gap_summary(state_pairs(subset(states, !zero_count_conflict)))

print(annual, row.names = FALSE)
print(data.frame(year = annual$year, wider = wide$matched_median,
                 within_region = regional$matched_median,
                 region_benchmark = regional$all_median,
                 checked_benchmark = checked$all_median), row.names = FALSE)

# How often does a given pair qualify across the eleven years?
matches <- subset(pairs, homicide_gap <= 0.5)
frequency <- table(paste(matches$a, matches$b))
print(head(sort(frequency, decreasing = TRUE)))
print(subset(matches, a == "MA" & b == "UT"), row.names = FALSE)
print(with(subset(matches, year == 2024), table(firearm_gap >= 9.5)))
