library(finalproject)
data(cdcmurd, cdcfiremort, package = "finalproject")

# Reverse the firearm rows so that matching by position would fail.
rates <- mortality_rates(cdcmurd, cdcfiremort[rev(seq_len(nrow(cdcfiremort))), ])
stopifnot(nrow(rates) == 550, !anyDuplicated(rates[c("state", "year")]),
          sum(is.na(rates$homicide)) == 25, !anyNA(rates$firearm),
          sum(rates$zero_count_conflict) == 4,
          rates$firearm[rates$state == "MA" & rates$year == 2024] == 3.8)

p <- state_pairs(rates)
clean <- state_pairs(subset(rates, !zero_count_conflict))
h <- state_pairs(mortality_rates(cdcmurd, years = 2024))
stopifnot(nrow(p) == 12282, nrow(clean) == 12093, nrow(h) == 1225,
          all(p$a < p$b), !anyDuplicated(p[c("year", "a", "b")]),
          sum(h$homicide_gap == 0.5) == 22, sum(h$homicide_gap <= 0.5) == 122)

annual <- gap_summary(clean)
raw <- gap_summary(p)
wider <- gap_summary(clean, margin = 1)
regional <- gap_summary(subset(clean, same_region))
stopifnot(identical(annual$year, 2014:2024), sum(annual$close_pairs) == 1231,
          identical(raw$close_pairs, annual$close_pairs),
          identical(raw$matched_median, annual$matched_median),
          sum(wider$close_pairs) == 2272, sum(regional$close_pairs) == 376,
          all(annual$matched_median < annual$eligible_median))
for (result in list(annual, raw, wider, regional)) {
  stopifnot(nrow(result) == 11, all(result$matched_median < result$all_median))
}

y <- subset(annual, year == 2024)
stopifnot(y$close_pairs == 122, y$pairs == 1225, y$eligible_pairs == 1128,
          y$eligible_median == 5.50, y$all_median == 5.90,
          isTRUE(all.equal(c(y$matched_q25, y$matched_median, y$matched_q75),
                           c(1.30, 3.25, 6.90))))

# A year with no matches must still have a benchmark.
empty <- gap_summary(subset(clean, year == 2024 & homicide_gap > 0.5))
stopifnot(empty$close_pairs == 0, is.na(empty$matched_median),
          is.finite(empty$all_median), is.na(empty$eligible_median),
          inherits(try(state_pairs(rates[c(1, 1), ]), silent = TRUE), "try-error"))

# The follow-up denominator omits matches without a rate the following year.
follow_up <- function(x) {
  first <- subset(x, year < 2024 & homicide_gap <= .5)
  both <- merge(first, transform(x, year = year - 1), by = c("a", "b", "year"))
  c(nrow(both), sum(both$homicide_gap.y <= .5),
    sum(both$homicide_gap.x == 0 & both$homicide_gap.y <= .5))
}
stopifnot(all(follow_up(p) == c(1089, 490, 54)),
          all(follow_up(clean) == c(1072, 490, 54)))
group <- subset(p, year == 2024 & homicide_gap == .1)
stopifnot(nrow(group) == 22, min(group$firearm_gap) == 0, max(group$firearm_gap) == 9.5,
          sum(group$firearm_gap == 9.5) == 1,
          subset(group, a == "MA" & b == "UT")$firearm_gap == 9.5,
          subset(group, a == "MI" & b == "PA")$firearm_gap == 0)
