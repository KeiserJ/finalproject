# Shared formatting for the two reports. All data and pair calculations run in R.
fmt <- function(x, digits = 2) formatC(x, format = "f", digits = digits)
interval <- function(lo, hi) paste(fmt(lo), fmt(hi), sep = " \u2013 ")
block_html <- function(...) {
  text <- paste0(..., collapse = "")
  knitr::asis_output(paste0("\n\n```{=html}\n", text, "\n```\n\n"))
}
asset <- function(name) paste(readLines(name, warn = FALSE, encoding = "UTF-8"),
                              collapse = "\n")
report_styles <- function() block_html("<style>\n", asset("study.css"), "\n</style>")

report_table <- function(x, labels, align = c("l", rep("r", ncol(x) - 1)),
                         caption = NULL) {
  out <- knitr::kable(x, format = "html", row.names = FALSE,
                      col.names = labels, align = align, caption = caption)
  block_html('<div class="study-scroll" tabindex="0" role="region" aria-label="',
             caption, '">', paste(out, collapse = "\n"), '</div>')
}

# The widgets use the same pairs as the numerical summaries, with no network calls.
explorer <- function(type, rates, pairs) {
  codes <- datasets::state.abb
  names <- stats::setNames(as.list(datasets::state.name), codes)
  rates <- split(rates, rates$year)
  pairs <- split(pairs, pairs$year)
  content <- list(names = names, rates = rates, pairs = pairs)
  if (type == "map") {
    content$paths <- state_paths()
    content$license <- asset("atlas-LICENSE.txt")
  }
  json <- jsonlite::toJSON(content, na = "null", auto_unbox = TRUE)
  block_html('<div id="study-explorer" class="study-explorer" hidden></div>\n',
             '<script type="application/json" id="study-data">', json, '</script>\n',
             '<script>\n(() => {\n',
             'const data = JSON.parse(document.getElementById("study-data").textContent);\n',
             'const root = document.getElementById("study-explorer");\n',
             'const years = Object.keys(data.rates).reverse();\n',
             asset(paste0(type, ".js")), '\nroot.hidden = false;\n})();\n</script>')
}

# Common figure styles for the two reports.
ink <- "#192E48"
slate <- "#505F72"
blue <- "#355F83"
accent <- "#882F46"
pale <- "#E1EBF3"
rule <- "#D9E0E7"

figure_type <- function() {
  theme(plot.background = element_rect(fill = "white", colour = NA),
        plot.title.position = "plot", plot.caption.position = "plot",
        plot.title = element_text(family = "serif", face = "bold", size = 14.4,
                                  colour = ink, margin = margin(b = 5)),
        plot.subtitle = element_text(size = 10.3, colour = slate, margin = margin(b = 9)),
        plot.caption = element_text(size = 9, hjust = 0, colour = slate,
                                    margin = margin(t = 8)),
        plot.margin = margin(6, 7, 5, 6))
}

study_theme <- function() {
  theme_minimal(base_size = 11) +
    theme(panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(),
          panel.grid.major.y = element_line(colour = rule, linewidth = .32),
          axis.text = element_text(colour = slate, size = 10),
          axis.title = element_blank(), legend.position = "none") +
    figure_type()
}
year_scale <- function() {
  scale_x_continuous(breaks = 2014:2024, expand = expansion(add = .45))
}
