# Run from the repository root with Rscript analysis/state_pairs.R
load("data/cdcmurd.rda")
load("data/cdcfiremort.rda")

years <- 2014:2024
h <- subset(cdcmurd, YEAR %in% years & Location %in% state.abb)
f <- subset(cdcfiremort, YEAR %in% years & Location %in% state.name)
homicide <- data.frame(state = h$Location, year = h$YEAR, homicide = h$Death.Rate)
firearm <- data.frame(state = state.abb[match(f$Location, state.name)],
                      year = f$YEAR, firearm = f$Death.Rate)
by <- c("state", "year")
stopifnot(!anyDuplicated(homicide[by]), !anyDuplicated(firearm[by]))
states <- merge(homicide, firearm, by = by, all = TRUE)
states$region <- state.region[match(states$state, state.abb)]

annual_summary <- function(x) {
  observed <- x[complete.cases(x), ]
  pair <- combn(seq_len(nrow(observed)), 2)
  left <- observed[pair[1, ], ]
  right <- observed[pair[2, ], ]
  # CDC reports rates to one decimal. Integer tenths include ties at 0.5 exactly.
  homicide_gap <- abs(round(10 * left$homicide) - round(10 * right$homicide))
  firearm_gap <- abs(left$firearm - right$firearm)
  close <- homicide_gap <= 5
  same_region <- left$region == right$region
  data.frame(
    year = x$year[1], states = nrow(observed), pairs = length(close),
    close_pairs = sum(close),
    matched_median = median(firearm_gap[close]),
    matched_q25 = unname(quantile(firearm_gap[close], 0.25)),
    matched_q75 = unname(quantile(firearm_gap[close], 0.75)),
    all_median = median(firearm_gap),
    wider_median = median(firearm_gap[homicide_gap <= 10]),
    regional_matched_median = median(firearm_gap[close & same_region]),
    regional_all_median = median(firearm_gap[same_region])
  )
}

annual <- do.call(rbind, lapply(split(states, states$year), annual_summary))
print(annual, row.names = FALSE)
