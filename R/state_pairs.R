#' Align state mortality rates from the two NCHS tables
#'
#' Keep the 50 states. Preserve missing rates and flag zero homicide rates
#' with positive counts so the analyst can explicitly test their influence.
#'
#' @param homicide The [cdcmurd] table, with two-letter state codes.
#' @param firearm Optional [cdcfiremort] table, with full state names.
#' @param years Calendar years to include.
#' @return One row per state and year with region, homicide rate, a logical
#'   flag named `zero_count_conflict`, and the firearm rate if supplied.
#'   Rates are age-adjusted deaths per 100,000 residents.
#' @export
#' @examples
#' data(cdcmurd)
#' data(cdcfiremort)
#' rates <- mortality_rates(cdcmurd, cdcfiremort, 2024)
#' head(rates)
mortality_rates <- function(homicide, firearm = NULL, years = 2014:2024) {
  codes <- datasets::state.abb
  names <- datasets::state.name
  h <- homicide[homicide$YEAR %in% years & homicide$Location %in% codes, ]
  if (!nrow(h)) stop("No state observations in the requested years.")
  region <- as.character(datasets::state.region[match(h$Location, codes)])
  region[region == "North Central"] <- "Midwest"
  rates <- data.frame(
    state = h$Location, year = h$YEAR, region = region,
    homicide = h$Death.Rate,
    zero_count_conflict = !is.na(h$Death.Rate) & h$Death.Rate == 0 &
      !is.na(h$Deaths) & h$Deaths > 0
  )
  key <- c("state", "year")
  if (anyDuplicated(rates[key])) stop("Duplicate state-year in homicide data.")
  if (!is.null(firearm)) {
    f <- firearm[firearm$YEAR %in% years & firearm$Location %in% names, ]
    other <- data.frame(state = codes[match(f$Location, names)], year = f$YEAR,
                        firearm = f$Death.Rate)
    if (anyDuplicated(other[key])) stop("Duplicate state-year in firearm data.")
    rates <- merge(rates, other, by = key, all.x = TRUE)
  }
  rates <- rates[order(rates$year, rates$state), ]
  rownames(rates) <- NULL
  rates
}

#' Form all distinct pairs of states within each year
#'
#' A state can belong to multiple pairs. Rows missing a required rate are
#' omitted. Gaps are calculated in integer tenths before conversion back
#' to the original units to respect the precision of the source tables.
#'
#' @param rates A data frame returned by [mortality_rates()].
#' @return A data frame with year, both state codes, a same-region indicator,
#'   and absolute gaps in homicide and (if supplied) firearm rates per 100,000.
#' @export
#' @examples
#' data(cdcmurd)
#' pairs <- state_pairs(mortality_rates(cdcmurd, years = 2024))
#' sum(pairs$homicide_gap <= 0.5)
state_pairs <- function(rates) {
  if (anyDuplicated(rates[c("year", "state")])) stop("Duplicate state-year.")
  cols <- intersect(c("homicide", "firearm"), names(rates))
  x <- rates[stats::complete.cases(rates[cols]), ]
  by_year <- split(x, x$year)
  by_year <- by_year[vapply(by_year, nrow, integer(1)) >= 2L]
  if (!length(by_year)) stop("At least two states in a year are needed.")
  results <- lapply(by_year, function(d) {
    ij <- utils::combn(seq_len(nrow(d)), 2L)
    i <- ij[1, ]
    j <- ij[2, ]
    gap <- function(v) abs(round(10 * v[i]) - round(10 * v[j])) / 10
    out <- data.frame(year = d$year[1], a = d$state[i], b = d$state[j],
                      same_region = d$region[i] == d$region[j],
                      homicide_gap = gap(d$homicide))
    if ("firearm" %in% cols) out$firearm_gap <- gap(d$firearm)
    out
  })
  out <- do.call(rbind, results)
  rownames(out) <- NULL
  out
}

#' Compare annual firearm mortality gaps under a homicide-rate margin
#'
#' @param pairs Output of [state_pairs()] including firearm gaps. For a
#'   regional comparison, pass only pairs with `same_region` equal to TRUE.
#' @param margin Maximum absolute homicide-rate gap, inclusive, per 100,000.
#' @return A data frame with counts, medians and quartiles for matched and
#'   all pairs in each year. A third median uses all pairs of states that
#'   have at least one match that year. Empty sets have missing summaries.
#' @export
#' @examples
#' data(cdcmurd)
#' data(cdcfiremort)
#' pairs <- state_pairs(mortality_rates(cdcmurd, cdcfiremort, 2024))
#' gap_summary(pairs)
#' gap_summary(pairs[pairs$same_region, ], margin = 1)
gap_summary <- function(pairs, margin = 0.5) {
  if (!"firearm_gap" %in% names(pairs) || !nrow(pairs))
    stop("Supply pairs with firearm gaps.")
  stopifnot(is.numeric(margin), length(margin) == 1L, is.finite(margin), margin >= 0)
  years <- lapply(split(pairs, pairs$year), function(p) {
    close <- p$homicide_gap <= margin
    eligible <- union(p$a[close], p$b[close])
    both <- p$a %in% eligible & p$b %in% eligible
    all <- p$firearm_gap
    matched <- all[close]
    q <- function(v, prob) stats::quantile(v, prob, names = FALSE)
    data.frame(
      year = p$year[1], pairs = nrow(p), close_pairs = sum(close),
      matched_median = stats::median(matched),
      matched_q25 = q(matched, 0.25), matched_q75 = q(matched, 0.75),
      all_median = stats::median(all),
      all_q25 = q(all, 0.25), all_q75 = q(all, 0.75),
      eligible_pairs = sum(both), eligible_median = stats::median(all[both])
    )
  })
  out <- do.call(rbind, years)
  rownames(out) <- NULL
  out
}
