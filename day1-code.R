
# in R, code comments work with the # symbol

# basic arithmetic

5 * 5

5^2

25/5

x = 5
x <- 5 # assignment operator
5 -> x # (right-direction version)

runif(n = 5)

# can do this:
runif(m <- 5)
# (but its bad practice)

# you can do this:
runif(n = sample_size <- 5)

# vectors:

y <- c(5, 3, 2, 5)

sum(y)  # add all elements
prod(y) # multiply all elements
diff(y) # subtract pairs of elements

y[1]
y[length(y)]

length(y)

str(y)

# vectorized operations:
y + 1
y*y
y^3


# matrix objects:

z <- matrix(data = y, ncol = 2, nrow = 2)

help(matrix)



# data frames and lists!

## named vector (not a list or data frame)

my_cat_vec <- c(
  name = "Felix",
  age = 9,
  gender = "male",
  type = "British Shorthair"
)

str(my_cat_vec)

my_cat_vec["name"]
my_cat_vec$name # fails

# named list

my_cat <- list(
  name = "Felix",
  age = 9,
  gender = "male",
  type = "British Shorthair"
)

str(my_cat)

my_dog <- list(
  name = "Penelope",
  age = 3,
  gender = "female",
  type = "Yorkshire Terrier"
)

str(my_dog)

# unnamed list

my_pets <- list(my_cat, my_dog)

length(my_cat)
length(my_dog)
length(my_pets)

str(my_cat)
str(my_pets)

my_fish <- list(
  name = "Nemo",
  gender = NA,
  type = "Clownfish"
)

# weird ways to combine lists:
my_pets <- list(my_cat, my_fish)
my_pets <- list(my_pets, my_fish)
str(my_pets)

my_pets <- list(my_cat, my_fish)
my_pets <- c(my_pets, my_fish)
str(my_pets)

# fix:
my_pets <- list(my_cat, my_fish)
my_pets <- c(my_pets, list(my_fish))
str(my_pets)


# best pattern for making a list of lists
my_pets <- list(my_cat, my_dog, my_fish)
str(my_pets)

# can write it out explicitly:
# unnamed list of (named) lists
my_pets <- list(
  list(
    name = "Felix",
    age = 9,
    gender = "male",
    type = "British Shorthair"
  ),
  list(
    name = "Penelope",
    age = 3,
    gender = "female",
    type = "Yorkshire Terrier"
  ),
  list(
    name = "Nemo",
    gender = NA,
    type = "Clownfish"
  )
)


# named list of (named) lists

my_pets <- list(
  my_cat = list(
    name = "Felix",
    age = 9,
    gender = "male",
    type = "British Shorthair"
  ),
  my_dog = list(
    name = "Penelope",
    age = 3,
    gender = "female",
    type = "Yorkshire Terrier"
  ),
  my_fish = list(
    name = "Nemo",
    gender = NA,
    type = "Clownfish"
  )
)


# DATA FRAMES ARE LISTS

my_pets_list <- list(
  name = c("Felix", "Penelope", "Nemo"),
  age = c(9, 3),
  gender = c("male", "female", NA),
  type = c("British Shorthair", "Yorkshire Terrier", "Clownfish")
)

# named list options:
class(my_pets_list$name)      # character vector
class(my_pets_list[["name"]]) # character vector
class(my_pets_list["name"])   # subset list

# unnamed list options:
class(my_pets_list[[1]]) # character vector
class(my_pets_list[1])   # subset list


# notice age is just missing for nemo!!

my_pets_df <- data.frame(
  name = c("Felix", "Penelope", "Nemo"),
  age = c(9, 3, NA),
  gender = c("male", "female", NA),
  type = c("British Shorthair", "Yorkshire Terrier", "Clownfish")
)

length(my_pets_df)
length(my_pets_df$name)

dim(my_pets_df) # matrix dimensions! 

prod(dim(my_pets_df))


my_pets_df$name[1]
my_pets_df[["name"]]
my_pets_df["name"]

class(my_pets_df$name)      # character vector
class(my_pets_df[["name"]]) # character vector
class(my_pets_df["name"])   # data.frame



# matrix addressesing [row, col]
my_pets_df[,1]
my_pets_df[1,]

str(my_pets_list)
str(my_pets_df)




# addressing named list entries:
my_cat$name
my_fish$name
my_fish$gender
my_fish$age

# addressing values inside the list
my_pets[[1]]

# recursive addresses
my_pets[[1]]$name


# for more info on structured data:
# https://babeheim.com/blog/2017-02-12-hierarchical-data-in-plain-text/







# types / classes!

class(5) # numeric
class(y) # numeric (vector)
class(z) # matrix array

a <- "banana"

class(a) # character
str(a)



# logicals

use_R <- TRUE

5 > 3

floor(5.3) == 5
round(5.3) == 5

round(5.6) == 5


# missingness

results <- c(TRUE, FALSE, NA, TRUE)

heights <- c(15, 12, NA, 6, NA)

heights > 10

# logical comparisons:

signal_1 <- FALSE
signal_2 <- NA

# OR operator:

signal_1 | signal_2
signal_1 || signal_2

# AND operator:

signal_1 & signal_2
signal_1 && signal_2

# vectorized OR operations:

signal_1 <- c(TRUE, FALSE, TRUE, FALSE)
signal_2 <- c(TRUE, FALSE, NA, NA)

signal_1 | signal_2  # works! pairwise logical evaluations
signal_1 || signal_2 # doesn't work with vectors!

# AND operators:

signal_1 & signal_2
signal_1 && signal_2


signal_1 <- TRUE
signal_2 <- NA
signal_1 & signal_2


# | vs ||

TRUE || stop("Something went wrong")
stop("Something went wrong") || TRUE


# any() and all()

my_readings <- c(5.3, 5.1, 3.0, -5.1, 0.0)

my_readings > 0        # vector of evaluations
any(my_readings > 0)   # whether ANY of the evaluations were TRUE
all(my_readings > 0)   # whether ALL of the evaluations were TRUE


# is data missing??

is.na(NA)
is.na(5.3251)
is.na(my_readings)

# are there missing values?!
any(is.na(my_readings)) # first pattern
!all(!is.na(my_readings)) # second pattern



# naming conventions!

myRespondentAge <- 35   # camelCase format
my_respondent_age <- 35  # snake_case
my.respondent.age <- 35  # archaic R format (don't use!)
MYRESPONDENTAGE <- 35
my-respondent-age        # doesn't work
3ages <- c(1, 2, 3)
ages3 <- c(1, 2, 3)

`my respondent age` <- 35


# control flow

for (i in 1:10) {
  print(i)
}

for (i in 1:10) {print(i)}

i <- 1
while (i <= 10) {print(i)} # infinite loop!

i <- 1
while (i <= 10) {
  print(i)
  i <- i + 1
}

my_blood_pressure <- 100

if (my_blood_pressure > 150) {
  print("your blood pressure is really high man")
}

# binary report
if (my_blood_pressure > 150) {
  print("your blood pressure is really high man")
} else {
  print("your blood pressure in not really high man")
}


# multiple outcome report

if (my_blood_pressure > 150) {
  print("your blood pressure is really high man")
} else if (my_blood_pressure < 80) {
  print("your blood pressure is really low")
} else {
  print("your blood pressure is normal")
}



# exercise: 
# write a loop
# use conditional logic within the loop
# specifically: give a number of blood pressure values in a vector
# test whether they are high, low, or normal

blood_pressures <- c(50, 100, 150, NA)

# option 1:
for (i in 1:length(blood_pressures)) {
  if (blood_pressures[i] > 150) {
    print("your blood pressure is really high man")
  } else if (blood_pressures[i] < 80) {
    print("your blood pressure is really low")
  } else {
    print("your blood pressure is normal")
  }
}

# option 2:
for (i in blood_pressures) {
  if (i > 150) {
    print("your blood pressure is really high man")
  } else if (i < 80) {
    print("your blood pressure is really low")
  } else {
    print("your blood pressure is normal")
  }
}

# option 3:
for (i in seq_along(blood_pressures)) {
  if (blood_pressures[i] > 150) {
    print("your blood pressure is really high man")
  } else if (blood_pressures[i] < 80) {
    print("your blood pressure is really low")
  } else {
    print("your blood pressure is normal")
  }
}


# two questions to think about:
# - how to anticipate missing values in any of the control logic we just did?
# - how to combine pets/cases/units with different or missing variables into 
#   a unified data structure?




