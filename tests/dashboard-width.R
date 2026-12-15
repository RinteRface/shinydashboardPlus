library(shinydashboardPlus)

render_dashboard <- function(title_width, sidebar_width = NULL, page_title = NULL) {
  htmltools::renderTags(dashboardPage(
    dashboardHeader(title = "Example dashboard", titleWidth = title_width),
    dashboardSidebar(width = sidebar_width),
    shinydashboard::dashboardBody(),
    title = page_title
  ))$head
}

default_dashboard <- render_dashboard(NULL)
custom_dashboard <- render_dashboard(300, "400px")
explicit_title <- render_dashboard(300, page_title = "Browser title")

stopifnot(
  grepl("<title>Example dashboard</title>", default_dashboard, fixed = TRUE),
  grepl("<title>Example dashboard</title>", custom_dashboard, fixed = TRUE),
  grepl("margin-left: 300px;", custom_dashboard, fixed = TRUE),
  grepl("width: 400px;", custom_dashboard, fixed = TRUE),
  grepl("<title>Browser title</title>", explicit_title, fixed = TRUE)
)
