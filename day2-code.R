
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


# maisy hallam's ggplot2 code:

data(iris) # load in the iris data

View(iris) # take a look at it

library(ggplot2) # load ggplot
# install.packages('ggplot2')

library(dplyr) # load dplyr

summary(iris) # take a look at a summary of the iris data, inc. range, mean, quartiles...

#HYPOTHESIS: The sepal length of flowers will increase as their petal length increases

# we can make a basic plot to show this for all flower species:

iris %>% ggplot(
  mapping = aes(x = Sepal.Width, y = Petal.Width)
) +
  geom_point(shape = 'triangle', colour = 'turquoise4')


# or we could filter our dataset to look at one flower species at a time:

iris %>% filter(Species == 'versicolor') -> versicolor_only

versicolor_only %>% ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length)
) +
  geom_point(shape = 'triangle', colour = 'turquoise4')


# or we could use facet wrap to make a plot with three panels, one for each species:

iris %>% ggplot(
  mapping = aes(x = Sepal.Width, y = Petal.Width)
) +
  geom_point(shape = 'triangle', colour = 'turquoise4') +
  facet_wrap('Species')

# we could also make a new variable to facet, using the mutate() function from dplyr
iris %>% mutate(
  big_sepal = Sepal.Width > 3.1,
  small_sepal = Sepal.Width < 3.0
) %>%
  ggplot(
  mapping = aes(x = Sepal.Length, y = Petal.Length)
) +
  geom_point(shape = 'triangle', colour = 'turquoise4') +
  facet_wrap('big_sepal')

#https://rstudio.github.io/cheatsheets/data-visualization.pdf # list of all the geoms

# HYPOTHESIS: Petal.Widths are larger in some Species than others

# we can make a boxplot using geom_boxplot()
iris %>% ggplot(
  mapping = aes(x = Species, y = Petal.Width)) +
    geom_boxplot()

# I want to look at the distribution of Sepal Widths
# the geom for a histogram is geom_histogram()
# histograms only need an x axis specified

iris %>% mutate(
  mean_sepal_width = mean(Sepal.Width)
) %>%
  ggplot() +
  geom_histogram(mapping = aes(x = Sepal.Width)) +
  geom_vline(aes(xintercept = mean_sepal_width), 
             colour = 'red', linetype = 'dashed')


iris %>%
  ggplot(
    mapping = aes(x = Sepal.Length, y = Petal.Length)
  ) +
  geom_point(aes(colour = Species, fill = Species), shape = 'circle filled') +
  # scale_fill_manual(values = c('pink', 'red','yellow')) + 
  scale_colour_manual(aesthetics = c('colour', 'fill'), values = c('violet','pink','orange')) +
  labs(title = 'Iris sepal length compared to petal length',
       x = 'Length of petal (cm)',
       y = 'Length of sepal (cm)') +
  facet_wrap('Species') +
  theme_bw() + 
  theme(plot.title = element_text(colour = 'red'),
        axis.title = element_text(size = 20, colour = 'blue'),
        axis.text = element_text(angle = 45),
        legend.position = 'top',
        panel.background = element_rect(fill ='pink'),
        panel.grid = element_line(colour = 'red')
        ) <- ugly_plot

# to save a plot: ggsave(filename,variable name)
ggsave('ugly_plot.png',ugly_plot)


https://ggplot2.tidyverse.org/reference/ggtheme.html # all the themes





# my notes for maisy's ggplot session

data(iris)

# Edgar Anderson's Iris Data
# This famous (Fisher's or Anderson's) iris data set gives the measurements in centimeters of the variables sepal length and width and petal length and width, respectively, for 50 flowers from each of 3 species of iris. The species are Iris setosa, versicolor, and virginica.
# 150 obs., of 5 variables

# Fisher RA (1936). “The Use of Multiple Measurements in Taxonomic Problems.” Annals of Eugenics, 7(2), 179–188. doi:10.1111/j.1469-1809.1936.tb02137.x.
# Anderson E (1935). “The Irises of the Gaspe Peninsula.” Bulletin of the American Iris Society, 59, 2–5.

library(ggplot2)
library(dplyr)

summary(iris)

iris |>
  group_by(Species) |>
  summarize(
    n_flowers = n(),
    sepal_length_avg = mean(Sepal.Length)
  )

# relationship between sepal length and petal length?
plot(iris$Sepal.Length, iris$Petal.Length)

# axes only!
iris %>%
  ggplot(
    mapping = aes(x = Sepal.Length, y = Petal.Length)
  )

# add points for a scatterplot
iris %>%
  ggplot(
    mapping = aes(x = Sepal.Length, y = Petal.Length)
  ) +
  geom_point(pch = 2)

# 
iris %>%
  ggplot(
    mapping = aes(x = Sepal.Length, y = Petal.Length)
  ) +
  geom_point(shape = "triangle", color = "pink")

point_shapes <- tibble::tribble(
  ~pch, ~shape_name,
  0L, "square open",
  1L, "circle open",
  2L, "triangle open",
  3L, "plus",
  4L, "cross",
  5L, "diamond open",
  6L, "triangle down open",
  7L, "square cross",
  8L, "asterisk",
  9L, "diamond plus",
  10L, "circle plus",
  11L, "star",
  12L, "square plus",
  13L, "circle cross",
  14L, "square triangle",
  15L, "square",
  16L, "circle",
  17L, "triangle",
  18L, "diamond",
  19L, "circle solid",
  20L, "bullet",
  21L, "circle filled",
  22L, "square filled",
  23L, "diamond filled",
  24L, "triangle filled",
  25L, "triangle down filled"
)

# shape can take pch codes!
iris %>%
  ggplot(
    mapping = aes(x = Sepal.Length, y = Petal.Length)
  ) +
  geom_point(shape = 2, color = "red")

iris %>%
  ggplot(
    mapping = aes(x = Sepal.Width, y = Petal.Width)
  ) +
  geom_point(shape = "circle", color = "turquoise4")

iris %>%
  filter(Species == "versicolor") %>%
  ggplot(aes(x = Sepal.Length, y = Petal.Length)) +
  geom_point(shape = "circle filled", fill = "red", color = "red4")

iris %>%
  filter(Species == "setosa") %>%
  ggplot(aes(x = Sepal.Length, y = Petal.Length)) +
  geom_point(shape = "circle filled", fill = "red", color = "red4")

iris %>%
  filter(Species == "virginica") %>%
  ggplot(aes(x = Sepal.Length, y = Petal.Length)) +
  geom_point(shape = "circle filled", fill = "red", color = "red4")

iris %>%
  mutate(wide_sepal = Sepal.Width > 3.1) %>%
  ggplot(aes(x = Sepal.Length, y = Petal.Length)) +
  geom_point(shape = "circle filled", fill = "#ffffff", color = "black") +
  facet_wrap(~wide_sepal)

# https://rstudio.github.io/cheatsheets/html/data-visualization.html

iris %>%
  mutate(wide_sepal = Sepal.Width > 3.1) %>%
  ggplot(aes(x = Sepal.Length, y = Petal.Length)) +
  geom_point(shape = "circle filled", fill = "#ffffff", color = "red") +
  facet_wrap(~wide_sepal) +
  theme_bw()


iris %>%
  ggplot(aes(x = Species, y = Petal.Length)) +
  geom_boxplot() +
  theme_bw()

iris %>%
  ggplot(aes(y = Species, x = Petal.Length)) +
  geom_boxplot() +
  theme_classic()

iris %>%
  ggplot() +
  geom_boxplot(aes(y = Species, x = Petal.Length)) +
  theme_classic()


iris %>%
  ggplot(aes(x = Sepal.Width)) +
  geom_histogram(col = "black", fill = "gray") +
  theme_classic()




# aes is the only command which tells ggplot to look iside the data frame

iris %>%
  ggplot(aes(x = Sepal.Width)) +
  geom_histogram(col = "black", fill = "gray") +
  geom_vline(aes(xintercept = median(Sepal.Width))) +
  theme_classic()


# adding titles / labels

iris %>%
  ggplot(aes(x = Sepal.Width)) +
  geom_histogram(col = "black", fill = "gray") +
  geom_vline(aes(xintercept = median(Sepal.Width))) +
  labs(
    title = "Iris Sepal Width",
    x = "Sepal Width",
    y = "Count",
  ) +
  theme_classic()


# can do scale_fill_manual and scale_color_manual to color the points

iris %>%
  ggplot(
    mapping = aes(
      x = Sepal.Width,
      y = Sepal.Length
    )
  ) +
  geom_point(
    aes(fill = Species),
    shape = "circle filled",
  )  +
  scale_fill_manual(
    values = c(
      "setosa" = "green",
      "versicolor" = "blue",
      "virginica" = "red"
    )
  ) +
  labs(
    title = "Iris Sepals",
    x = "Sepal Width",
    y = "Sepal Length",
  ) + 
  theme_bw()

iris %>%
  ggplot(
    mapping = aes(
      x = Sepal.Width,
      y = Sepal.Length
    )
  ) +
  geom_point(
    aes(color = Species, fill = Species),
    shape = "circle filled",
  )  +
  scale_color_manual(
    values = c(
      "setosa" = "black",
      "versicolor" = "white",
      "virginica" = "black"
    )
  ) +
  scale_fill_manual(
    values = c(
      "setosa" = "green",
      "versicolor" = "blue",
      "virginica" = "red"
    )
  ) +
  labs(
    title = "Iris Sepals",
    x = "Sepal Width",
    y = "Sepal Length",
  ) + 
  theme_bw()


iris %>%
  ggplot(
    mapping = aes(
      x = Sepal.Width,
      y = Sepal.Length
    )
  ) +
  geom_point(
    aes(color = Species, fill = Species),
    shape = "circle filled",
  )  +
  scale_color_manual(
    values = c(
      "setosa" = "black",
      "versicolor" = "white",
      "virginica" = "black"
    )
  ) +
  scale_fill_manual(
    values = c(
      "setosa" = "green",
      "versicolor" = "blue",
      "virginica" = "red"
    )
  ) +
  labs(
    title = "Iris Sepals",
    x = "Sepal Width",
    y = "Sepal Length",
  ) + 
  theme(
    panel.background = element_rect(fill = "pink"),
    panel.grid = element_line(color= "red")
  )

# saves the last plot plotted
ggsave("ulgy_plot.png", height = 3.5, width = 5, units = "in")





iris %>%
  ggplot(
    mapping = aes(
      x = Sepal.Width,
      y = Sepal.Length,
      color = Species,
      fill = Species
    )
  ) +
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    se = TRUE,
    alpha = 0.15
  ) +
  geom_point(
    shape = "circle filled",
  )  +
  scale_color_manual(
    values = c(
      "setosa" = "gray50",
      "versicolor" = "gray20",
      "virginica" = "gray20"
    )
  ) +
  scale_fill_manual(
    values = c(
      "setosa" = "green1",
      "versicolor" = "blue4",
      "virginica" = "red2"
    )
  ) +
  labs(
    title = "Iris Sepals",
    x = "Sepal Width",
    y = "Sepal Length",
  ) + 
  theme_bw()


# modfying the legend position?

iris %>%
  ggplot(
    mapping = aes(
      x = Sepal.Width,
      y = Sepal.Length,
      color = Species,
      fill = Species
    )
  ) +
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    se = TRUE,
    alpha = 0.15
  ) +
  geom_point(
    shape = "circle filled",
  )  +
  scale_color_manual(
    values = c(
      "setosa" = "gray50",
      "versicolor" = "gray20",
      "virginica" = "gray20"
    )
  ) +
  scale_fill_manual(
    values = c(
      "setosa" = "green1",
      "versicolor" = "blue4",
      "virginica" = "red2"
    )
  ) +
  labs(
    title = "Iris Sepals",
    x = "Sepal Width",
    y = "Sepal Length",
  ) + 
  theme_bw() +
  theme(
    legend.position = "top"
  )


# adding viridis?

iris %>%
  ggplot(
    mapping = aes(
      x = Sepal.Width,
      y = Sepal.Length,
      color = Species,
      fill = Species
    )
  ) +
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    se = TRUE,
    alpha = 0.15
  ) +
  geom_point(
    shape = "circle filled",
  )  +
  scale_color_viridis_d(option = "magma", begin = 0.4, end = 0.7) +
  scale_fill_viridis_d(option = "magma", begin = 0.4, end = 0.7) +
  labs(
    title = "Iris Sepals",
    x = "Sepal Width",
    y = "Sepal Length",
  ) + 
  theme_bw() +
  theme(
    legend.position = "top"
  )








