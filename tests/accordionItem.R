library(shinydashboardPlus)

target <- accordionItem("Details", title = "Hidden", id = "target-panel")
default <- accordionItem("Other", title = "Visible")
stopifnot(identical(target$attribs$id, "target-panel"), is.null(default$attribs$id))

html <- as.character(accordion(target, default, id = "sections"))
stopifnot(
  grepl('id="target-panel"', html, fixed = TRUE),
  grepl('href="#collapse_sections_1"', html, fixed = TRUE),
  grepl('id="collapse_sections_1"', html, fixed = TRUE),
  grepl('href="#collapse_sections_2"', html, fixed = TRUE)
)
