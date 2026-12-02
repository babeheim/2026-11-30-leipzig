
# long data

# wide data

dat <- read.csv("gapminder_data.csv")

# what does a row represent? 
# gapminder: one country-year

# data model!
gap <- data.frame(
  country = c("Germany", "Germany", "USA", "USA", "Japan", "Japan"),
  year = c(1962, 2002, 1962, 2002, 1962, 2002),
  pop = c(1234, 2345, 5555, 6666, 2313, 2345),
  gpdPercap = c(40, 45, 65, 70, 60, 65)
)

# wide version of gap!?
# imagine each row is a country

install.packages("tibble")
library(tibble)

# a 'long' format (country-year)
gap <- tribble(
  ~country, ~year, ~pop, ~gpdPercap,
  "Germany", 1962, 1234,         40,
  "Germany", 2002, 2345,         45,
  "USA",     1962, 5555,         65,
  "USA",     2002, 6666,         70,
  "Japan",   1962, 2313,         60,
  "Japan",   2002, 2345,         65,
)

gap_wide <- tribble(
  ~country, ~pop_1962, ~pop_2002, ~gdpPercap_1962, ~gdpPercap_2002,
  "Germany",     1234,      2345,              40,              45,
  "USA",         5555,      6666,              65,              70,
  "Japan",       2313,      2345,              60,              65,
)

# 'super-long' format (EAV table)

gap_superlong <- tribble(
  ~country, ~year,  ~attribute, ~value,
  "Germany", 1962,       "pop",   1234,
  "Germany", 1962, "gpdPercap",     40,
  "Germany", 2002,       "pop",   2345,
  "Germany", 2002, "gpdPercap",     45,
  "USA",     1962,       "pop",   5555,
  "USA",     1962, "gpdPercap",     65,
  "USA",     2002,       "pop",   6666,
  "USA",     2002, "gpdPercap",     70,
  "Japan",   1962,       "pop",   2313,
  "Japan",   1962, "gpdPercap",     60,
  "Japan",   2002,       "pop",   2345,
  "Japan",   2002, "gpdPercap",     65,
)


# for reshaping data
library(tidyr)
library(dplyr)

# long to superlong!

gap %>%
  tidyr::pivot_longer(
    cols = c("pop", "gpdPercap"),
    names_to = "attribute",
    values_to = "value"
  )

# superlong to long

gap_superlong %>%
  pivot_wider(
    names_from = attribute,
    values_from = value
  )


# wide to superlong

# 'basic idea'
gap_wide %>%
  pivot_longer(
    cols = c("pop_1962", "pop_2002", "gdpPercap_1962", "gdpPercap_2002"),
    names_to = "attibute_year",
    values_to = "value"
  )

# lets fix it up to look / behave nice 

gap_wide %>%
  pivot_longer(
    cols = c(starts_with("pop"), starts_with("gdpPercap")),
    names_to = "attribute_year",
    values_to = "value"
  ) %>%
  separate(
    attribute_year,
    into = c("attribute", "year"),
    sep = "_"
  ) %>%
  select(
    country,
    year,
    attribute,
    value
  )



# wide to long
# wide (to superlong) to long (not the most efficient)

gap_wide %>%
  pivot_longer(
    cols = c(starts_with("pop"), starts_with("gdpPercap")),
    names_to = "attribute_year",
    values_to = "value"
  ) %>%
  separate(
    attribute_year,
    into = c("attribute", "year"),
    sep = "_"
  ) %>%
  select(
    country,
    year,
    attribute,
    value
  ) %>%
  pivot_wider(
    names_from = attribute,
    values_from = value
  )

# more efficient?
gap_wide %>%
  pivot_longer(
    cols = ~country,
    names_to = c(".value", "year"),
    names_sep = "_",
    names_transform = list(year = as.numeric)
  )




# superlong (EAV) to wide

gap_superlong %>%
  unite(attribute_year, attribute, year, sep = "_") %>%
  pivot_wider(
    names_from = attribute_year,
    values_from = value
  )


# long to wide
# long (to superlong/EAV) to wide

gap %>%
  tidyr::pivot_longer(
    cols = c("pop", "gpdPercap"),
    names_to = "attribute",
    values_to = "value"
  ) %>%
  unite(attribute_year, attribute, year, sep = "_") %>%
  pivot_wider(
    names_from = attribute_year,
    values_from = value
  )



# wrangling the (messy, unstandardized) data

gap_1962 <- tribble(
  ~Country,  ~Pop, ~GpdPercap,
  "Germany", 1234,         40,
  "USA",     5555,         65,
  "Japan",   2313,         60,
)

write.csv(gap_1962, "gap_1962.csv", row.names = FALSE)

gap_2002 <- tribble(
  ~country,  ~pop, ~gpd_percap,
  "Germany", 2345,         45,
  "USA",     6666,         70,
  "Japan",   2345,         65,
)

write.csv(gap_2002, "gap_2002.csv", row.names = FALSE)


# select the files using regular expressions!

gap_files <- list.files(".", pattern = "^gap\\_", full.names = TRUE)

mapper <- tribble(
  ~old_name,      ~standard_name,
  "gpd_percap",    "gdpPercap",
  "Country",       "country",
  "Pop",           "pop",
  "GpdPercap",     "gdpPercap"
)

mapper <- setNames(mapper$old_name, mapper$standard_name)

for (i in seq_along(gap_files)) {
  temp <- read.csv(gap_files[i])
  temp <- dplyr::rename(temp, any_of(mapper))
  temp$year <- as.numeric(substr(gap_files[i], 7, 10))
  temp$source <- gap_files[i]
  if (i == 1) {
    gap <- temp
  } else {
    gap <- dplyr::bind_rows(gap, temp)
  }
}





# https://github.com/babeheim/2026-11-30-leipzig/blob/gh-pages/cardio-project-site-example.zip


