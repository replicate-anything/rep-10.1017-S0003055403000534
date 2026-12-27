# Substantive checks for Table 1 — Fearon & Laitin (APSR 2003)
#
# Expectations live in truth/tab_1.csv: Prior war coefficient and SE, plus
# column N, for each of the five published models. The package injects
# load_step_truth(), compare_truth_claims(), and model_term_stat() when it
# sources this file.

#' @param object List of five glm objects from `make_tab_1()`.
substantive_check_tab_1 <- function(object) {
  stopifnot(is.list(object), length(object) == 5L)
  claims <- load_step_truth()
  if (is.null(claims) || !nrow(claims)) {
    stop("Missing truth table for tab_1 (expected truth/tab_1.csv).", call. = FALSE)
  }
  got <- vapply(seq_len(nrow(claims)), function(i) {
    col <- as.integer(claims$column[[i]])
    if (is.na(col) || col < 1L || col > length(object)) {
      stop("Unknown Table 1 column locator: ", claims$column[[i]], call. = FALSE)
    }
    model_term_stat(
      object[[col]],
      term = claims$term[[i]],
      statistic = claims$statistic[[i]]
    )
  }, numeric(1))
  compare_truth_claims(claims, got, label = "Table 1 published")
}
