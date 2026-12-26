# 01: Download the TGE monthly indices file (optional, a copy is already in data/raw/)

library(rvest)

# Find the Excel links on the TGE page
url <- "https://tge.pl/Statistic-data"
page <- rvest::read_html(url)
elements <- html_elements(page, "a")
hrefs <- html_attr(elements, "href")
hrefs_filtered <- stringr::str_detect(hrefs, "xlsx") & !is.na(hrefs)
encoded <- URLencode(hrefs[hrefs_filtered])
print(encoded)
links <- xml2::url_absolute(encoded, url)
print(links)

# Save the monthly indices file
dir.create("../data/raw", recursive = TRUE, showWarnings = FALSE)
download.file(links[stringr::str_detect(links, "monthly_indices")], "../data/raw/tge_monthly_indices.xlsx", mode = "wb")
