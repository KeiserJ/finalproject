# Figure 2 in the homicide analysis. Each cell retains its actual year, including
# years for which NCHS did not report a rate.
massachusetts_history <- function(h, close) {
  ma <- subset(h, state == "MA")
  ma_pairs <- subset(close, a == "MA" | b == "MA")
  partners <- setdiff(union(ma_pairs$a, ma_pairs$b), "MA")
  cells <- subset(h, state %in% partners)
  reference <- ma$homicide[match(cells$year, ma$year)]
  cells$gap <- abs(round(10 * cells$homicide) - round(10 * reference)) / 10
  cells$matched <- !is.na(cells$gap) & cells$gap <= .5
  counts <- aggregate(cbind(n = cells$matched, observed = !is.na(cells$gap)),
                      list(state = cells$state), sum)
  counts <- counts[order(-counts$n, counts$state), ]
  counts$name <- state.name[match(counts$state, state.abb)]
  counts$y <- rev(seq_len(nrow(counts)))
  cells$y <- counts$y[match(cells$state, counts$state)]
  cells$x <- cells$year - 2013
  cells$label <- ifelse(is.na(cells$gap), "NA",
                        ifelse(cells$zero_count_conflict, "*", fmt(cells$gap, 1)))
  cells$fill <- ifelse(cells$matched, blue, "#EEF1F5")
  cells$colour <- ifelse(cells$matched, "white", slate)
  # The two cells that determine whether Idaho and Utah qualify for all 11 years.
  edge <- subset(cells, (state == "ID" & year == 2019) | (state == "UT" & year == 2023))
  totals <- aggregate(matched ~ x, cells, sum)
  stopifnot(nrow(cells) == 143, sum(cells$matched) == nrow(ma_pairs),
            counts$n[1] == 11, counts$n[2] == 10)
  ggplot() +
    geom_tile(data = cells, aes(x, y, fill = fill), width = .94, height = .91) +
    geom_text(data = cells, aes(x, y, label = label, colour = colour), size = 3.05) +
    geom_tile(data = edge, aes(x, y), width = .86, height = .80, fill = NA,
              colour = "white", linewidth = 1.8) +
    geom_tile(data = edge, aes(x, y), width = .91, height = .88, fill = NA,
              colour = accent, linewidth = .82) +
    geom_text(data = counts, aes(x = -2.45, y, label = name), hjust = 0,
              colour = ink, size = 3.32) +
    geom_text(data = counts, aes(x = 12.48, y, label = paste(n, "/", observed)),
              size = 3.22, fontface = "bold", colour = ink) +
    geom_text(data = totals, aes(x, y = 14.16, label = x + 2013),
              size = 3.1, fontface = "bold", colour = ink) +
    annotate("text", x = -2.45, y = 14.16, label = "Comparison state", hjust = 0,
             fontface = "bold", size = 3.28, colour = ink) +
    annotate("text", x = 12.48, y = 14.16, label = "n / N", size = 3.2,
             fontface = "bold", colour = ink) +
    annotate("segment", x = -2.45, xend = 13.35, y = .32, yend = .32,
             colour = "#AEBCCA", linewidth = .35) +
    annotate("text", x = -2.45, y = -.32, hjust = 0, label = "Matched states", size = 3.3,
             fontface = "bold", colour = ink) +
    geom_text(data = totals, aes(x, y = -.32, label = matched),
              fontface = "bold", colour = ink, size = 3.3) +
    coord_cartesian(xlim = c(-2.52, 13.4), ylim = c(-.86, 14.76), expand = FALSE) +
    scale_fill_identity() + scale_colour_identity() +
    labs(title = "Figure 2. Homicide mortality relative to Massachusetts, 2014–2024",
         subtitle = "Absolute difference in age-adjusted homicide rates per 100,000 residents",
         caption = "Dark cells indicate matches (≤0.5 per 100,000).   n / N = years matched / years with recorded rates.") +
    theme_void(base_size = 11) + figure_type()
}

# For dots at or near the same value, keep the horizontal position exact.
# Choose the smallest unused vertical offset, then centre each cluster.
stack_offsets <- function(x, clearance = .365) {
  idx <- order(x)
  xx <- x[idx]
  level <- integer(length(x))
  for (i in seq_along(xx)) {
    near <- which(seq_along(xx) < i & abs(xx[i] - xx) < clearance)
    level[i] <- min(setdiff(0:length(xx), level[near]))
  }
  cluster <- cumsum(c(TRUE, diff(xx) >= clearance))
  centred <- ave(level, cluster, FUN = max) / 2 - level
  centred[order(idx)]
}

# Figure 1 in the firearm analysis. Keep the six observed gaps discrete.
pair_strip <- function(last, benchmark) {
  x <- last
  x$label <- paste(x$a, x$b, sep = "\u2013")
  x$row <- 6 - round(10 * x$homicide_gap)
  x$y <- x$row + .123 * ave(x$firearm_gap, x$row, FUN = stack_offsets)
  groups <- aggregate(firearm_gap ~ row, x, median)
  groups$n <- tabulate(x$row, nbins = 6)
  named <- subset(x, paste(a,b) %in% c("CA MT","MI PA","MA UT","CA WY"))
  named$left <- named$firearm_gap > 15
  named$tx <- named$firearm_gap + ifelse(named$left, -.38, .48)
  named$ty <- named$row + ifelse(named$a == "MI", .38, .26)
  named$label <- paste(named$label, fmt(named$firearm_gap, 1), sep = "  ")
  stopifnot(nrow(x) == 122, nrow(named) == 4, max(abs(x$row - x$y)) < .45)
  ggplot() +
    annotate("rect", xmin = -.33, xmax = 17.45, ymin = 4.5, ymax = 5.5,
             fill = "#EEF3F8") +
    annotate("segment", x = -.33, xend = 17.45, y = 1:6, yend = 1:6,
             colour = rule, linewidth = .3) +
    annotate("segment", x = benchmark, xend = benchmark, y = .53, yend = 6.5,
             colour = slate, linetype = "22", linewidth = .48) +
    annotate("text", x = benchmark, y = 6.77,
             label = sprintf("All pairs, median = %.2f", benchmark), size = 3.2,
             colour = slate) +
    geom_point(data = x, aes(firearm_gap, y), colour = "white", shape = 21,
               fill = blue, size = 2.35, stroke = .3) +
    geom_point(data = named, aes(firearm_gap, y), shape = 23,
               fill = accent, colour = "white", size = 3.25, stroke = .35) +
    geom_segment(data = named, aes(x = firearm_gap, y = y, xend = tx, yend = ty),
                 linewidth = .29, colour = accent) +
    geom_text(data = named, aes(tx, ty, label = label, hjust = as.numeric(left)),
              fontface = "bold", colour = accent, size = 3.15) +
    geom_text(data = groups, aes(x = -3.07, y = row, label = fmt((6 - row)/10, 1)),
              size = 3.55, fontface = "bold", colour = ink) +
    geom_text(data = groups, aes(x = -1.32, y = row, label = n), size = 3.35,
              colour = slate) +
    geom_text(data = groups, aes(x = 19.25, y = row, label = fmt(firearm_gap)),
              size = 3.55, fontface = "bold", colour = ink) +
    annotate("text", x = c(-3.07,-1.32,19.25), y = 6.77,
             label = c("Homicide\nrate gap", "Pairs", "Median firearm\nrate gap"), size = 3.02, lineheight = .99,
             colour = ink, fontface = "bold") +
    annotate("text", x = seq(0,16,2), y = .38, label = seq(0,16,2),
             size = 3.3, colour = slate) +
    annotate("text", x = 8, y = -.15, label = "Absolute firearm mortality rate difference per 100,000 residents",
             size = 3.27, colour = ink) +
    coord_cartesian(xlim = c(-4.04,21.04), ylim = c(-.48,7.24), expand = FALSE) +
    labs(title = "Figure 1. Firearm mortality differences among matched state pairs, 2024",
         subtitle = "Distribution by absolute difference in age-adjusted homicide rates per 100,000 residents (122 pairs)") +
    theme_void(base_size = 11) + figure_type()
}
