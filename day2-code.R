
# Download gapminder_data.csv from:
# https://swcarpentry.github.io/r-novice-gapminder/02-project-intro.html

# ctrl+l wipes the output from the R console

# library(here) can automate setting the working directory!

# options for saving pretty tables
# library(kable) outputs to markdown, excel, CSV, python
# library(officer) outputs to word documents

file.exists("gapminder_data.csv")
file.exists("~/Desktop/gapminder_data.csv")


dat <- read.table("gapminder_data.csv", header = TRUE, sep = ",")

dat <- read.csv("gapminder_data.csv")

# basic question: what does a row represent?!?!

sort(unique(dat$country))
table(dat$country)

str(dat)

range(dat$year) # 1952 - 2007
min(dat$year)
max(dat$year)
sort(unique(dat$year)) # 5 year intervals!

install.packages("dplyr") # using the CRAN archive
library(dplyr)

# pipe version of sort(unique(dat$country))
dat$country %>% 
  unique() %>%
  sort()

# summarize example (better than table() for data frames)
dat_summary <- dat %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  )

dat %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_summary


dat %>%
  group_by(continent) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_continent_summary


dat %>%
  group_by(year) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_year_summary

dat %>%
  group_by(country) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_country_summary




dat %>%
  group_by(continent, year) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_continent_year_summary


dat %>%
  filter(continent == "Asia") %>%
  group_by(year) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_asia_year_summary


# imagine you want to filter to both Asia and Africa only

dat %>%
  filter(
    continent == "Asia" |
    continent == "Africa"
  ) %>%
  group_by(year) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_asia_africa_year_summary


dat %>%
  filter(continent %in% c("Asia", "Africa")) %>%
  group_by(year) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) %>% 
  select(year, n_countries, avg_life_exp) -> dat_asia_year_summary

write.csv(dat_asia_year_summary, "gapminder_asia_year_summary.csv", row.names = FALSE)


dat %>%
  filter(year > 1980) %>%
  filter(continent %in% c("Asia", "Africa")) %>%
  group_by(year) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) -> dat_asia_year_post_1980_summary

# lots of data munging!
dat %>%
  filter(year > 1980) %>%
  filter(continent %in% c("Asia", "Africa")) %>%
  group_by(year) %>%
  summarize(
    n_rows = n(),
    n_countries = length(unique(country)),
    first_year = min(year),
    last_year = max(year),
    avg_life_exp = mean(lifeExp),
    n_continents = length(unique(continent))
  ) %>%
  filter(year %in% c(1982, 1987, 2002)) %>%
  select(year, n_countries, avg_life_exp)









