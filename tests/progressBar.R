library(shinydashboardPlus)

bar <- progressBar(value = 50, max = 52)$children[[1]]$attribs
percent <- as.numeric(sub("^width: (.*)%$", "\\1", bar$style))
stopifnot(
  isTRUE(all.equal(percent, 100 * 50 / 52)),
  identical(bar[["aria-valuemin"]], 0),
  identical(bar[["aria-valuemax"]], 52),
  identical(bar[["aria-valuenow"]], 50)
)

stopifnot(
  identical(progressBar(50)$children[[1]]$attribs$style, "width: 50%"),
  identical(progressBar(20, min = 10, max = 30, vertical = TRUE)$children[[1]]$attribs$style, "height: 50%"),
  identical(progressBar(10, min = 10, max = 30)$children[[1]]$attribs$style, "width: 0%"),
  identical(progressBar(30, min = 10, max = 30)$children[[1]]$attribs$style, "width: 100%"),
  identical(progressBar(5, min = 5, max = 5)$children[[1]]$attribs$style, "width: 100%")
)
