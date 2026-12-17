box_style <- function(...) {
  box <- shinydashboardPlus::box(...)
  body <- htmltools::tagQuery(box)$find(".box-body")$selectedTags()[[1L]]
  htmltools::tagGetAttribute(body, "style")
}

sidebar <- shinydashboardPlus::boxSidebar("Sidebar contents", id = "sidebar")

stopifnot(
  is.null(box_style()),
  identical(box_style(height = 760), "height: 760px;"),
  identical(box_style(height = "1000px"), "height: 1000px;"),
  identical(box_style(id = "card", title = "Box", sidebar = sidebar), "padding: 10px;"),
  identical(
    box_style(id = "card", title = "Box", height = "1000px", sidebar = sidebar),
    "height: 1000px; padding: 10px;"
  )
)
