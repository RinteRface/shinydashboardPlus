library(shinydashboardPlus)

profile <- function(...) as.character(dashboardUser(...))
has <- function(text, ...) grepl(text, profile(...), fixed = TRUE)

stopifnot(
  has("<p>Dashboard Title</p>", title = "Dashboard Title"),
  has("<p>Dashboard Title</p>", name = "", title = "Dashboard Title"),
  has("<p>Will</p>", name = "Will", title = ""),
  has("<p>Will - Dashboard Title</p>", name = "Will", title = "Dashboard Title"),
  has("<small>Dashboard Title</small>", name = "Will", subtitle = "Dashboard Title")
)
