# Projected U.S. Census cartographic boundaries via us-atlas 3.0.1.
# https://cdn.jsdelivr.net/npm/us-atlas@3.0.1/states-albers-10m.json
# Decode the local TopoJSON once at render time. No remote map tiles are used.
state_paths <- function() {
  topo <- jsonlite::read_json("states-albers-10m.json", simplifyVector = FALSE)
  scale <- unlist(topo$transform$scale)
  origin <- unlist(topo$transform$translate)
  arcs <- lapply(topo$arcs, function(x) {
    xy <- matrix(unlist(x), ncol = 2L, byrow = TRUE)
    xy <- apply(xy, 2L, cumsum)
    round(sweep(sweep(xy, 2L, scale, "*"), 2L, origin, "+"), 1L)
  })
  # Negative arc indices encode the bitwise complement of the forward index.
  ring <- function(ids) {
    segments <- lapply(unlist(ids), function(i) {
      if (i >= 0) return(arcs[[i + 1L]])
      xy <- arcs[[-i]]
      xy[rev(seq_len(nrow(xy))), , drop = FALSE]
    })
    xy <- do.call(rbind, segments)
    stopifnot(all(xy[1, ] == xy[nrow(xy), ]))
    paste0("M", paste(xy[, 1], xy[, 2], sep = ",", collapse = " "), "Z")
  }
  shapes <- topo$objects$states$geometries
  labels <- vapply(shapes, function(g) g$properties$name, character(1))
  selected <- shapes[match(datasets::state.name, labels)]
  paths <- lapply(selected, function(g) {
    polys <- if (g$type == "Polygon") list(g$arcs) else g$arcs
    rings <- do.call(c, polys)
    paste0(vapply(rings, ring, character(1)), collapse = "")
  })
  stats::setNames(paths, datasets::state.abb)
}
