library(shinydashboardPlus)

for (color in c("yellow", "red")) {
  item <- productListItem(title = "Product", subtitle = "Price", color = color)
  stopifnot(grepl(paste0("\\bbg-", color, "\\b"), as.character(item)))
}
