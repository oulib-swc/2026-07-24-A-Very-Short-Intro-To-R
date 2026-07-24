# =============================================================================
# R FOR SOCIAL SCIENTISTS -- COMPLETE WORKSHOP SCRIPT
# =============================================================================
#
# Source lesson : Data Carpentry, "R for Social Scientists"
#                 https://datacarpentry.github.io/r-socialsci/
# Lesson license: CC-BY 4.0 by the lesson authors (The Carpentries).
#                 This script is a derivative work; comments and section
#                 structure added for workshop use.
#
# Dataset       : SAFI (Studying African Farmer-Led Irrigation), a survey of
#                 farming and irrigation practices in Tanzania and Mozambique.
#                 Interviews were conducted Nov 2016 - Jun 2017.
#                 We use the OpenRefine-cleaned subset, SAFI_clean.csv, in
#                 which missing values are recorded as the string "NULL".
#
# HOW TO USE THIS FILE
#   1. Open RStudio and create a new project (File > New Project).
#   2. File > New File > R Script, then save it as script.R
#   3. Copy the sections below into your script as we work through them.
#   4. Run a line with Ctrl+Enter (Windows/Linux) or Cmd+Return (Mac).
#   5. Run the sections IN ORDER. Later sections rely on objects created
#      earlier (especially `interviews`).
#
# A NOTE ON THIS WORKSHOP
#   Section 5 (tidyr) is OPTIONAL and may be skipped. If we skip it, read the
#   note at the top of Section 6 -- there is a one-line download that gives you
#   the dataset the plotting section needs.
#
# CONVENTIONS USED IN THIS FILE
#   #  ordinary explanatory comment
#   ## comment that was part of the original lesson code
#   Lines that are commented out on purpose are marked "(do not run)" or
#   "(uncomment to run)". These are either deliberate errors used for teaching
#   or commands that open a viewer window.
#
# =============================================================================




# =============================================================================
# SECTION 0 -- BEFORE WE START: SETUP, PROJECTS, AND PACKAGES
# =============================================================================
# Goal: get R, RStudio, the packages, and the data in place, and understand
# what the working directory is.
#
# Why projects? Keeping data, scripts, and outputs together in one folder means
# your code uses RELATIVE paths ("data/SAFI_clean.csv") instead of absolute
# paths ("C:/Users/yourname/Desktop/..."). Relative paths keep working when you
# move the folder or send it to a colleague.
# -----------------------------------------------------------------------------

# --- Check where R is currently looking for files ----------------------------
getwd()          # prints the current working directory

# setwd('my/path') would change it, but AVOID this. It hard-codes a path that
# only exists on your machine. Use an RStudio Project instead.


# --- Create the folder structure we will use ---------------------------------
# Keep raw data separate from anything your script generates. If a generated
# file is deleted you can re-create it by re-running the script; raw data you
# cannot re-create, so it stays untouched in data/.
dir.create('r_workshop')
dir.create("data")          # raw, unaltered data lives here
dir.create("data_output")   # datasets our script writes out
dir.create("fig_output")    # figures our script writes out


# --- Download the dataset ----------------------------------------------------
# mode = "wb" means "write binary" and prevents line-ending corruption on
# Windows. It is good practice for any downloaded file.

# GitHub Link: https://github.com/datacarpentry/r-socialsci/blob/main/episodes/data/SAFI_clean.csv
# or 
# use the downloaded file or 

# download.file(
#   "https://raw.githubusercontent.com/datacarpentry/r-socialsci/main/episodes/data/SAFI_clean.csv",
#   "data/SAFI_clean.csv", mode = "wb"
# )


# --- Install the packages we need (run ONCE per machine) ---------------------
# install.packages() downloads from CRAN and needs an internet connection.
# You only install a package once, but you must load it with library() in
# every new R session.
#
# (uncomment to run -- skip if already installed)
# install.packages("tidyverse")   # a bundle: readr, dplyr, tidyr, ggplot2, ...
# install.packages("here")        # builds file paths from the project root

# See everything currently installed:
installed.packages()            # (uncomment to run -- long output)




# =============================================================================
# SECTION 1 -- INTRODUCTION TO R
# =============================================================================
# Goal: objects, assignment, functions and arguments, vectors, data types,
# subsetting, and missing data. No external data needed yet.
# -----------------------------------------------------------------------------

# --- 1.1 R as a calculator ---------------------------------------------------
3 + 5
12 / 7


# --- 1.2 Creating (naming) objects -------------------------------------------
# `<-` is the assignment operator: it assigns the value on the RIGHT to the
# name on the LEFT. Shortcut: Alt + -  (Windows/Linux), Option + -  (Mac).
# `=` also works in most contexts, but `<-` is the convention in R because the
# direction of assignment is explicit.
area_hectares <- 1.0

# Naming rules and conventions:
#   - cannot start with a number (x2 is fine, 2x is not)
#   - R is case sensitive: age and Age are different objects
#   - avoid names of existing objects/functions: c, T, mean, data, df, weights
#   - avoid dots in names (my.dataset) -- dots have special meaning in R
#   - preferred style is snake_case: average_income, no_membrs
#   - nouns for objects, verbs for functions

# Assignment prints nothing. Force printing two ways:
area_hectares <- 1.0    # doesn't print anything
(area_hectares <- 1.0)  # parentheses around the call print the value
area_hectares           # or just type the object name

# Arithmetic with a named object (1 hectare is about 2.47 acres):
2.47 * area_hectares

# Reassigning a name replaces its value:
area_hectares <- 2.5
2.47 * area_hectares

# IMPORTANT: assignment is a snapshot, not a live link.
area_acres <- 2.47 * area_hectares   # calculated from area_hectares = 2.5
area_hectares <- 50                  # change the input...
area_acres                           # ...but area_acres does NOT update


# --- EXERCISE: what is the current value of area_acres, 123.5 or 6.175? ------
# Solution: 6.175. The line that computed area_acres has not been re-run
# since area_hectares changed. R does not recalculate automatically.


# --- 1.3 Comments ------------------------------------------------------------
# Everything to the right of # on a line is ignored by R.
# Shortcut to comment/uncomment selected lines: Ctrl+Shift+C (Cmd+Shift+C).
area_hectares <- 1.0                  # land area in hectares
area_acres <- area_hectares * 2.47    # convert to acres
area_acres                            # print land area in acres


# --- EXERCISE: r_length, r_width, r_area ------------------------------------
# Create r_length and r_width, then r_area from them. Show that changing
# r_length or r_width does not change r_area.
# NOTE: `length` is a built-in R function, so RStudio may autocomplete it to
# length(). This is why we prefix with r_.
r_length <- 2.5
r_width <- 3.2
r_area <- r_length * r_width
r_area

# change the values of r_length and r_width
r_length <- 7.0
r_width <- 6.5
# the value of r_area isn't changed
r_area


# --- 1.4 Functions and their arguments ---------------------------------------
# A function takes ARGUMENTS as input and usually returns a VALUE.
# Running a function is called "calling" it.

# This example is illustrative -- `a` does not exist yet, so it would error.
# b <- sqrt(a)                        # (do not run)

sqrt(9)                               # a working version

# Some arguments have DEFAULTS. These are called options.
round(3.14159)                        # default: round to 0 decimal places

args(round)                           # list a function's arguments + defaults
?round                                # open the help page

round(3.14159, digits = 2)            # override the default
round(3.14159, 2)                     # positional: same result, less explicit
round(digits = 2, x = 3.14159)        # named arguments can go in any order

# Good practice: put required arguments first and positionally, and NAME the
# optional ones. It makes code readable without consulting the help page.


# --- 1.5 Vectors and data types ----------------------------------------------
# A vector is a series of values of the SAME type. c() combines values.
hh_members <- c(3, 7, 10, 6)                                # numeric vector
hh_members

respondent_wall_type <- c("muddaub", "burntbricks", "sunbricks")  # character
respondent_wall_type
# The quotes are essential. Without them R looks for objects with those names
# and throws an error.

# Inspecting vectors:
length(hh_members)          # how many elements
length(respondent_wall_type)

typeof(hh_members)          # "double"
typeof(respondent_wall_type)# "character"

str(hh_members)             # compact structure summary -- very useful later
str(respondent_wall_type)

# Growing a vector by re-combining it with new values:
possessions <- c("bicycle", "radio", "television")
possessions <- c(possessions, "mobile_phone")   # add to the end
possessions <- c("car", possessions)            # add to the beginning
possessions

# The 6 atomic vector types in R:
#   "character"  text
#   "numeric" / "double"   real numbers
#   "logical"    TRUE / FALSE
#   "integer"    whole numbers, written with an L suffix (e.g. 2L)
#   "complex"    numbers with an imaginary part (e.g. 1 + 4i)
#   "raw"        bitstreams (not covered)
#
# Other data structures built on these: list, matrix, data.frame, factor, array.


# --- EXERCISE: what happens when you mix types in one vector? ---------------
# Solution: R COERCES everything to a single type -- the "common denominator"
# that loses the least information. Use class() or typeof() to check.
num_char <- c(1, 2, 3, "a")
num_logical <- c(1, 2, 3, TRUE)
char_logical <- c("a", "b", "c", TRUE)
tricky <- c(1, 2, 3, "4")

class(num_char)      # character -- numbers became "1", "2", "3"
class(num_logical)   # numeric   -- TRUE became 1
class(char_logical)  # character -- TRUE became "TRUE"
class(tricky)        # character

# --- EXERCISE (continued): how many "TRUE" strings in combined_logical? -----
num_logical <- c(1, 2, 3, TRUE)
char_logical <- c("a", "b", "c", TRUE)
combined_logical <- c(num_logical, char_logical)
combined_logical
# Solution: only ONE. Coercion happens the first time each vector is created
# and there is no memory of earlier types. The TRUE in num_logical had already
# become 1, so it ends up as "1", not "TRUE".
#
# The coercion hierarchy is:  logical -> integer -> numeric -> character


# --- 1.6 Subsetting vectors --------------------------------------------------
# Square brackets extract elements by position. R counts from 1 (not 0).
respondent_wall_type <- c("muddaub", "burntbricks", "sunbricks")
respondent_wall_type[2]              # second element
respondent_wall_type[c(3, 2)]        # several elements, in the order you ask

# Indices may repeat, producing a longer vector than the original:
more_respondent_wall_type <- respondent_wall_type[c(1, 2, 3, 2, 1, 3)]
more_respondent_wall_type


# --- 1.7 Conditional subsetting ----------------------------------------------
# A logical vector selects the TRUE positions.
hh_members <- c(3, 7, 10, 6)
hh_members[c(TRUE, FALSE, TRUE, TRUE)]

# In practice the logical vector comes from a test, not typed by hand:
hh_members > 5                       # returns TRUE/FALSE for each element
hh_members[hh_members > 5]           # keep only the values above 5

# Combine tests with & (AND -- both must be true) and | (OR -- at least one):
hh_members[hh_members < 4 | hh_members > 7]
hh_members[hh_members >= 4 & hh_members <= 7]

# Comparison operators:  <  >  <=  >=  ==  !=
# Note: == tests equality; = performs assignment. Do not confuse them.

# Testing membership in a set. The long way with |:
possessions <- c("car", "bicycle", "radio", "television", "mobile_phone")
possessions[possessions == "car" | possessions == "bicycle"]

# The clean way with %in% -- "is each element of the left found in the right?"
possessions %in% c("car", "bicycle")
possessions %in% c("car", "bicycle", "motorcycle", "truck", "boat", "bus")
possessions[possessions %in% c("car", "bicycle", "motorcycle", "truck", "boat", "bus")]
# The result of %in% is always the same length as the LEFT vector.


# --- 1.8 Missing data --------------------------------------------------------
# R has a dedicated value for missing data: NA. Most calculations return NA if
# any input is NA -- deliberately, so missing data is hard to overlook.
rooms <- c(2, 1, 1, NA, 7)
mean(rooms)                    # NA
max(rooms)                     # NA

mean(rooms, na.rm = TRUE)      # na.rm = TRUE ignores missing values
max(rooms, na.rm = TRUE)

## Extract those elements which are not missing values.
## The ! character is also called the NOT operator
rooms[!is.na(rooms)]

## Count the number of missing values.
## is.na() returns a logical vector (TRUE/FALSE = 1/0) so sum() counts them
sum(is.na(rooms))

## Return the object with incomplete cases removed
na.omit(rooms)

## Extract those elements which are complete cases
rooms[complete.cases(rooms)]


# --- EXERCISE: NAs, median, and counting -------------------------------------
rooms <- c(1, 2, 1, 1, NA, 3, 1, 3, 2, 1, 1, 8, 3, 1, NA, 1)

# 1. new vector with the NAs removed
rooms_no_na <- rooms[!is.na(rooms)]
# or
rooms_no_na <- na.omit(rooms)

# 2. the median
median(rooms, na.rm = TRUE)

# 3. how many households use more than 2 rooms for sleeping
rooms_above_2 <- rooms_no_na[rooms_no_na > 2]
length(rooms_above_2)


# --- 1.9 Getting help --------------------------------------------------------
# ?function_name        opens the help page          e.g. ?round
# args(function_name)   lists arguments and defaults
# help(package = "dplyr")  package-level documentation
#
# Beyond R itself: search the internet with your error message; Stack Overflow
# (use the [r] tag) works well. Ask a colleague. Explaining the problem out
# loud often reveals it ("rubber duck debugging").
#
# On generative AI: the lesson recommends avoiding AI chatbots during the
# workshop. The reasoning is that the fundamentals you build by writing and
# fixing your own code are exactly what you need in order to judge whether
# AI-generated code is correct. Novice-level questions are also heavily
# represented in training data, so early accuracy can give a misleading
# impression of reliability on harder problems.




# =============================================================================
# SECTION 2 -- STARTING WITH DATA
# =============================================================================
# Goal: read a CSV into a data frame, inspect it, subset it, work with factors,
# and handle dates.
#
# A DATA FRAME is the standard structure for tabular data in R: a table whose
# columns are vectors of equal length. Because each column is a vector, each
# column holds exactly ONE data type.
# -----------------------------------------------------------------------------

# --- 2.1 Load packages and import the data -----------------------------------
library(tidyverse)   # loads readr, dplyr, tidyr, ggplot2, forcats, lubridate...
library(here)        # here() builds paths from your project root

# NOTE ON CONFLICTS: loading tidyverse masks stats::filter() and stats::lag()
# with the dplyr versions. R uses the most recently loaded package's version.
# Two helpers if this ever bites you:
#   conflicted::conflict_scout()                    # show conflicts
#   conflict_prefer("filter", "dplyr")              # set a preference
# You can also always be explicit: stats::filter() vs dplyr::filter()

# na = "NULL" tells readr that the string "NULL" means missing, so it becomes NA
interviews <- read_csv(
  here("r_workshop", "data", "SAFI_clean.csv"),
  na = "NULL")

## inspect the data
interviews
## Try also
## view(interviews)
## head(interviews)

# here() takes folder and file names as separate arguments:
#   here("data", "SAFI_clean.csv")
# or equivalently with a forward slash (on ALL operating systems):
#   here("data/SAFI_clean.csv")

# read_csv() vs read.csv():
#   read_csv()  readr; returns a TIBBLE; leaves column names as-is
#   read.csv()  base R; returns a data.frame; converts "interview date" to
#               "interview.date"
# Related readers: read_csv2() (semicolon-delimited, comma decimal separator),
# read_tsv() (tab-separated), read_delim() (specify your own).

class(interviews)
# "spec_tbl_df" "tbl_df" "tbl" "data.frame"
# A tibble IS a data frame, with nicer printing. Column types are shown under
# the names: <dbl> double, <chr> character, <dttm> date-time.

# THE COLUMNS OF THE SAFI DATASET
#   key_ID                unique id for each observation
#   village               village name
#   interview_date        date of interview
#   no_membrs             number of members in the household
#   years_liv             years living in this or a neighbouring village
#   respondent_wall_type  wall material of the house
#   rooms                 number of rooms used for sleeping
#   memb_assoc            member of an irrigation association?
#   affect_conflicts      affected by conflicts with other irrigators?
#   liv_count             number of livestock owned
#   items_owned           list of items owned (semicolon-separated)
#   no_meals              meals per day
#   months_lack_food      months with insufficient food (semicolon-separated)
#   instanceID            unique identifier for the form submission


# --- 2.2 Inspecting data frames ----------------------------------------------
# Size
dim(interviews)     # c(rows, columns)
nrow(interviews)
ncol(interviews)

# Content
head(interviews)    # first 6 rows
tail(interviews)    # last 6 rows

# Names
names(interviews)   # column names (colnames() is a synonym)

# Summary
str(interviews)      # structure: class, length, content of each column
summary(interviews)  # summary statistics per column
glimpse(interviews)  # dplyr/tibble version -- transposed, very readable

# Most of these are "generic": they work on many object types, not just tibbles.


# --- 2.3 Subsetting data frames ----------------------------------------------
# Coordinates are [row, column]. Rows first, always.
## first element in the first column of the tibble
interviews[1, 1]

## first element in the 6th column of the tibble
interviews[1, 6]

## first column of the tibble (as a vector)
interviews[[1]]

## first column of the tibble (as a tibble)
interviews[1]

## first three elements in the 7th column of the tibble
interviews[1:3, 7]

## the 3rd row of the tibble
interviews[3, ]

## equivalent to head_interviews <- head(interviews)
head_interviews <- interviews[1:6, ]

# `:` creates a sequence. Try 1:10 and 10:1.

# The minus sign EXCLUDES indices:
interviews[, -1]          # The whole tibble, except the first column
interviews[-c(7:131), ]   # Equivalent to head(interviews)

# Subsetting by column NAME. Note what each returns:
interviews["village"]       # Result is a tibble
interviews[, "village"]     # Result is a tibble
interviews[["village"]]     # Result is a vector
interviews$village          # Result is a vector

# TIP: subsetting a tibble with [ always gives a tibble back. This is NOT true
# of base data.frames, which sometimes silently return a vector.


# --- EXERCISE: pulling out specific rows -------------------------------------
## 1. a tibble containing only row 100
interviews_100 <- interviews[100, ]

## 2. the last row, found programmatically rather than typed
# Saving `n_rows` to improve readability and reduce duplication
n_rows <- nrow(interviews)
interviews_last <- interviews[n_rows, ]

## 3. the middle row (the dataset has an odd number of rows)
interviews_middle <- interviews[median(1:n_rows), ]

## 4. reproduce head() using negative indexing
interviews_head <- interviews[-(7:n_rows), ]

# Why n_rows instead of typing 131? If the data changes, the code still works.


# --- 2.4 Factors -------------------------------------------------------------
# A FACTOR represents categorical data. It is stored as integers with labels
# ("levels"), and can be ordered (ordinal) or unordered (nominal).
# Factors look like character vectors but behave like integers -- be careful.

# By default R sorts levels ALPHABETICALLY, regardless of the order they appear:
respondent_floor_type <- factor(c("earth", "cement", "cement", "earth"))
levels(respondent_floor_type)    # "cement" "earth"  -- c before e
nlevels(respondent_floor_type)

# Reorder levels when the order is meaningful (e.g. low/medium/high), or just
# to control how they appear in a plot:
respondent_floor_type            # current order
respondent_floor_type <- factor(respondent_floor_type,
                                levels = c("earth", "cement"))
respondent_floor_type            # after re-ordering

# RENAMING a level with fct_recode() from forcats (part of the tidyverse).
# Say "cement" should have been "brick":
levels(respondent_floor_type)
respondent_floor_type <- fct_recode(respondent_floor_type, brick = "cement")

## as an alternative, we could change the "cement" level directly using the
## levels() function, but we have to remember that "cement" is the second level
# levels(respondent_floor_type)[2] <- "brick"

levels(respondent_floor_type)
respondent_floor_type

# ORDERED factors. R cannot tell nominal from ordinal on its own -- you say so.
# Note the levels are now printed with < signs to show ranking.

# Can I rank the categories?
# No → Nominal
# Yes → Ordinal

respondent_floor_type_ordered <- factor(respondent_floor_type,
                                        ordered = TRUE)
respondent_floor_type_ordered    # after setting as ordered factor


# --- 2.5 Converting factors --------------------------------------------------
# Factor -> character is straightforward:
as.character(respondent_floor_type)

# Factor -> number is a classic trap. as.numeric() returns the underlying
# INTEGER CODES, not the labels, and gives no warning:
year_fct <- factor(c(1990, 1983, 1977, 1998, 1990))

as.numeric(year_fct)                     # Wrong! And there is no warning...
as.numeric(as.character(year_fct))       # Works...
as.numeric(levels(year_fct))[year_fct]   # The recommended way.

# The recommended version does three things:
#   levels(year_fct)                get the labels
#   as.numeric(levels(year_fct))    convert labels to numbers
#   [year_fct]                      index those numbers by the integer codes


# --- 2.6 Renaming factors and a first plot -----------------------------------
## create a vector from the data frame column "memb_assoc"
memb_assoc <- interviews$memb_assoc

## convert it into a factor
memb_assoc <- as.factor(memb_assoc)

## let's see what it looks like
memb_assoc

## bar plot of the number of interview respondents who were
## members of irrigation association:
plot(memb_assoc)
# plot() on a factor gives a quick count of each level. Notice that the NAs do
# not appear -- respondents with no recorded answer are invisible in this plot.

# Recode the missing values so they can be counted and seen:
## Let's recreate the vector from the data frame column "memb_assoc"
memb_assoc <- interviews$memb_assoc

## replace the missing data with "undetermined"
memb_assoc[is.na(memb_assoc)] <- "undetermined"

## convert it into a factor
memb_assoc <- as.factor(memb_assoc)

## let's see what it looks like
memb_assoc

## bar plot of the number of interview respondents who were
## members of irrigation association:
plot(memb_assoc)


# --- EXERCISE: capitalise the levels and put Undetermined last ---------------
## Rename levels.
memb_assoc <- fct_recode(memb_assoc, No = "no",
                         Undetermined = "undetermined", Yes = "yes")
## Reorder levels. Note we need to use the new level names.
memb_assoc <- factor(memb_assoc, levels = c("No", "Yes", "Undetermined"))
plot(memb_assoc)


# --- 2.7 Formatting dates ( Not covered in the workshop)----------------------------------------------------
# Best practice: make each component of a date available separately.
str(interviews)

# lubridate is installed with the tidyverse and loaded by library(tidyverse) in
# recent versions. For tidyverse 2022 and earlier, load it explicitly:
library(lubridate)

# read_csv() already recognised interview_date as a date-time column:
dates <- interviews$interview_date
str(dates)                       # POSIXct

# Extract day, month, year into new columns.
# The $ on the LEFT of <- creates a new column.
interviews$day   <- day(dates)
interviews$month <- month(dates)
interviews$year  <- year(dates)
interviews                       # three new columns at the end

# More often, dates arrive as plain text and must be converted:
char_dates <- c("7/31/2012", "8/9/2014", "4/30/2016")
str(char_dates)                  # chr -- just strings

# as_date() with an explicit format. %m month, %d day, %Y four-digit year.
as_date(char_dates, format = "%m/%d/%Y")

# Getting the format wrong fails LOUDLY, which is what you want.
as_date(char_dates, format = "%m/%d/%y")   # %y = TWO-digit year -> all NA
as_date(char_dates, format = "%d/%m/%y")   # day/month swapped -> parse errors

# Simpler: the ymd() / mdy() / dmy() helpers name the ORDER of the parts and
# figure out the separators themselves.
mdy(char_dates)




# =============================================================================
# SECTION 3 -- DATA WRANGLING WITH dplyr
# =============================================================================
# Goal: the six verbs that cover most day-to-day data manipulation.
#
#   select()     subset COLUMNS
#   filter()     subset ROWS by condition
#   mutate()     create new columns from existing ones
#   group_by()   split data into groups
#   summarize()  collapse each group to a single-row summary
#   arrange()    sort
#   count()      count discrete values
#
# NOTE: tidyverse functions accept both British and American spellings
# (summarise / summarize). This script uses the American spelling throughout.
# -----------------------------------------------------------------------------

# Re-read the data so everyone starts this section from the same place.
## load the tidyverse
library(tidyverse)
library(here)

interviews <- read_csv(here("r_workshop", "data", "SAFI_clean.csv"), na = "NULL")

## inspect the data
interviews

## preview the data
# view(interviews)


# --- 3.1 select(): choosing columns ------------------------------------------
# First argument is the data frame; the rest are the columns to KEEP.
# to select columns throughout the dataframe
select(interviews, village, no_membrs, months_lack_food)

# to do the same thing with subsetting
interviews[c("village","no_membrs","months_lack_food")]

# to select a series of connected columns
select(interviews, village:respondent_wall_type)   # read as "from ... to ..."


# --- 3.2 filter(): choosing rows ---------------------------------------------
# filters observations where village name is "Chirodzo"
filter(interviews, village == "Chirodzo")

# AND: multiple conditions separated by commas -- ALL must be satisfied
# filters observations with "and" operator (comma)
# output dataframe satisfies ALL specified conditions
filter(interviews, village == "Chirodzo",
                   rooms > 1,
                   no_meals > 2)

# The same thing written with the & operator
# filters observations with "&" logical operator
# output dataframe satisfies ALL specified conditions
filter(interviews, village == "Chirodzo" &
                   rooms > 1 &
                   no_meals > 2)

# OR: | means AT LEAST ONE condition must be satisfied
# filters observations with "|" logical operator
# output dataframe satisfies AT LEAST ONE of the specified conditions
filter(interviews, village == "Chirodzo" | village == "Ruaca")


# --- 3.3 Pipes ---------------------------------------------------------------
# How do you select AND filter? Three options.

# Option 1 -- intermediate objects. Readable, but clutters the environment.
interviews2 <- filter(interviews, village == "Chirodzo")
interviews_ch <- select(interviews2, village:respondent_wall_type)

# Option 2 -- nesting. Compact, but R reads it inside-out, so it gets hard to
# follow quickly.
interviews_ch <- select(filter(interviews, village == "Chirodzo"),
                         village:respondent_wall_type)

# Option 3 -- PIPES. The output of the left becomes the FIRST argument of the
# function on the right, so you no longer name the data frame each time.
# Two pipes exist:
#   |>    native pipe, built into R 4.1.0 and later  (used in this lesson)
#   %>%   magrittr pipe, comes with dplyr / tidyverse
# They behave the same for almost all everyday use.
# Shortcut: Ctrl+Shift+M (Cmd+Shift+M). Which pipe it inserts is set in
# Tools > Global Options.
#
# Read |> as the word "then":
#   take interviews, THEN filter, THEN select.
interviews |>
    filter(village == "Chirodzo") |>
    select(village:respondent_wall_type)

# To keep the result, assign it. Note the final object name is on the FAR LEFT.
interviews_ch <- interviews |>
    filter(village == "Chirodzo") |>
    select(village:respondent_wall_type)

interviews_ch

# WATCH OUT: the pipe goes at the END of a line, never the start of the next.


# --- EXERCISE: association members, three columns ----------------------------
interviews |>
    filter(memb_assoc == "yes") |>
    select(affect_conflicts, liv_count, no_meals)


# --- 3.4 mutate(): creating new columns --------------------------------------
# Unit conversions, ratios, indices -- anything computed from other columns.
# Here: average number of people per sleeping room.
interviews |>
    mutate(people_per_room = no_membrs / rooms)

# Often you want to drop missing values first. `!` negates, so !is.na(x) means
# "keep the rows where x is NOT missing".
interviews |>
    filter(!is.na(memb_assoc)) |>
    mutate(people_per_room = no_membrs / rooms)


# --- EXERCISE: total meals served per household per day ----------------------
# Only village and total_meals, only rows where total_meals > 20.
# The ORDER of the verbs matters: you must create the column before you can
# filter on it, and you must filter before you drop the columns you filtered on.
interviews_total_meals <- interviews |>
    mutate(total_meals = no_membrs * no_meals) |>
    filter(total_meals > 20) |>
    select(village, total_meals)


# --- 3.5 Split-apply-combine: group_by() and summarize() ---------------------
# SPLIT the data into groups, APPLY a calculation to each, COMBINE the results.
# group_by() takes the CATEGORICAL columns that define the groups.

# average household size by village
interviews |>
    group_by(village) |>
    summarize(mean_no_membrs = mean(no_membrs))

# group by more than one variable
interviews |>
    group_by(village, memb_assoc) |>
    summarize(mean_no_membrs = mean(no_membrs))
# The result stays GROUPED (note the "# Groups:" line in the output), which can
# surprise you in later steps.

# ungroup() removes the grouping:
interviews |>
    group_by(village, memb_assoc) |>
    summarize(mean_no_membrs = mean(no_membrs)) |>
    ungroup()

# Drop the rows where membership was not recorded:
interviews |>
    filter(!is.na(memb_assoc)) |>
    group_by(village, memb_assoc) |>
    summarize(mean_no_membrs = mean(no_membrs))

# Several summaries at once, on the same or different variables:
interviews |>
    filter(!is.na(memb_assoc)) |>
    group_by(village, memb_assoc) |>
    summarize(mean_no_membrs = mean(no_membrs),
              min_membrs = min(no_membrs))

# arrange() sorts the result -- ascending by default:
interviews |>
    filter(!is.na(memb_assoc)) |>
    group_by(village, memb_assoc) |>
    summarize(mean_no_membrs = mean(no_membrs),
              min_membrs = min(no_membrs)) |>
    arrange(min_membrs)

# desc() sorts descending:
interviews |>
    filter(!is.na(memb_assoc)) |>
    group_by(village, memb_assoc) |>
    summarize(mean_no_membrs = mean(no_membrs),
              min_membrs = min(no_membrs)) |>
    arrange(desc(min_membrs))


# --- 3.6 count(): counting observations --------------------------------------
interviews |>
    count(village)

interviews |>
    count(village, sort = TRUE)      # sort = TRUE puts the largest first


# --- EXERCISE: how many households eat two meals a day? Three? --------------
interviews |>
   count(no_meals)


# --- EXERCISE: mean, min, max household size per village, plus n ------------
# n() counts the rows in the current group.
interviews |>
  group_by(village) |>
  summarize(
      mean_no_membrs = mean(no_membrs),
      min_no_membrs = min(no_membrs),
      max_no_membrs = max(no_membrs),
      n = n()
  )


# --- EXERCISE: largest household interviewed in each month -------------------
# if not already included, add month, year, and day columns
library(lubridate) # load lubridate if not already loaded
interviews |>
    mutate(month = month(interview_date),
           day = day(interview_date),
           year = year(interview_date)) |>
    group_by(year, month) |>
    summarize(max_no_membrs = max(no_membrs))




# =============================================================================
# SECTION 4 (Not covered in this workshop) -- DATA WRANGLING WITH tidyr
# =============================================================================
# ** OPTIONAL FOR THIS WORKSHOP -- we may skip or only skim this section. **
#
# If we skip it, you can still do Section 5: there is a one-line download at
# the top of Section 5 that fetches the prepared `interviews_plotting` dataset.
#
# Goal: reshape between "long" and "wide" layouts, and split cells that hold
# multiple values.
#
# THE THREE RULES OF TIDY DATA
#   1. Each variable has its own column
#   2. Each observation has its own row
#   3. Each value has its own cell
#
# LONG vs WIDE
#   long -- each observation on one row; what nearly every R function expects
#   wide -- columns represent LEVELS of a variable rather than variables;
#           easier to read on screen, harder for R to work with
# -----------------------------------------------------------------------------

# Re-read the data so this section stands alone.
## load the tidyverse
library(tidyverse)
library(here)

interviews <- read_csv(here("data", "SAFI_clean.csv"), na = "NULL")

## inspect the data
interviews

## preview the data
# view(interviews)


# --- 4.1 Confirming the current layout ---------------------------------------
# Are the 131 key_IDs actually unique?
interviews |>
  select(key_ID) |>
  distinct() |>
  nrow()

# A random sample confirms one row per interview -- this is a "long" layout.
interviews |>
  filter(village == "Chirodzo") |>
  select(key_ID, village, interview_date, instanceID) |>
  sample_n(size = 10)


# --- 4.2 pivot_wider(): one column per item owned ----------------------------
# The problem: items_owned packs several values into one cell, separated by
# semicolons. That breaks tidy rule 3.
#
# pivot_wider() takes three main arguments:
#   the data
#   names_from   the column whose VALUES become new column NAMES
#   values_from  the column whose values FILL those new columns
# plus values_fill, which supplies a value for empty cells.
#
# We build the pipeline in stages. Each stage is explained, then the whole
# thing is shown together.

# STAGE 1 -- separate_longer_delim() splits each semicolon-separated cell into
# its own ROW. A household with a television and a solar panel now has 2 rows.
#   separate_longer_delim(items_owned, delim = ";")
#
# STAGE 2 -- some respondents owned none of the listed items, giving NA.
# replace_na() takes a list() of column = replacement pairs.
#   replace_na(list(items_owned = "no_listed_items"))
#
# STAGE 3 -- create a column that is TRUE for every row. Every row exists
# because that household owned that item, so TRUE is always correct. This
# becomes the value that fills the new wide columns.
#   mutate(items_owned_logical = TRUE)
#
# STAGE 4 -- count items per household with a GROUPED mutate. Unlike
# summarize(), mutate() keeps every row and adds a column. if_else() handles
# the households with no items so they get 0 rather than 1.
#   group_by(key_ID) |>
#   mutate(number_items = if_else(items_owned == "no_listed_items", 0, n()))
#
# STAGE 5 -- pivot to wide. values_fill = FALSE means "this household does not
# own this item" rather than NA.

# The complete pipeline. Note two new columns created in one mutate() call.
interviews_items_owned <- interviews |>
  separate_longer_delim(items_owned, delim = ";") |>
  replace_na(list(items_owned = "no_listed_items")) |>
  group_by(key_ID) |>
  mutate(items_owned_logical = TRUE,
         number_items = if_else(items_owned == "no_listed_items", 0, n())) |>
  pivot_wider(names_from = items_owned,
              values_from = items_owned_logical,
              values_fill = list(items_owned_logical = FALSE))

interviews_items_owned
# Same number of rows as before, but many more columns -- one per item.
# The original items_owned column is gone: pivot_wider() drops it by default.

dim(interviews)
dim(interviews_items_owned)

# What this layout makes easy -- respondents per village owning a bicycle:
interviews_items_owned |>
  filter(bicycle) |>
  group_by(village) |>
  count(bicycle)

# Average number of items owned per village:
interviews_items_owned |>
    group_by(village) |>
    summarize(mean_items = mean(number_items))


# --- EXERCISE: do the same for months_lack_food ------------------------------
# Note: households that did not lack food recorded "none".
months_lack_food <- interviews |>
  separate_longer_delim(months_lack_food, delim = ";") |>
  group_by(key_ID) |>
  mutate(months_lack_food_logical = TRUE,
         number_months_lack_food = if_else(months_lack_food == "none", 0, n())) |>
  pivot_wider(names_from = months_lack_food,
              values_from = months_lack_food_logical,
              values_fill = list(months_lack_food_logical = FALSE))


# --- 4.3 pivot_longer(): the reverse operation -------------------------------
# pivot_longer() takes four main arguments:
#   the data
#   cols       the columns to gather up
#   names_to   name of the new column that will hold the OLD COLUMN NAMES
#   values_to  name of the new column that will hold the VALUES
interviews_long <- interviews_items_owned |>
  pivot_longer(cols = bicycle:car,
               names_to = "items_owned",
               values_to = "items_owned_logical")

interviews_long
# Compare the structure of interviews_long and interviews_items_owned.


# --- EXERCISE: count respondents per village per item, for ALL items --------
# In long format you can count every item at once using the items_owned column,
# which the wide format cannot do in a single call.
interviews_long |>
  filter(items_owned_logical) |>
  group_by(village) |>
  count(items_owned)


# --- 4.4 Building the dataset used for plotting ------------------------------
# months_lack_food has the same multiple-values-per-cell problem as items_owned.
# We apply the same treatment to both and call the result interviews_plotting,
# because that is what the ggplot2 section uses.
## Plotting data ##
interviews_plotting <- interviews |>
  ## pivot wider by items_owned
  separate_longer_delim(items_owned, delim = ";") |>
  replace_na(list(items_owned = "no_listed_items")) |>
  ## Use of grouped mutate to find number of rows
  group_by(key_ID) |>
  mutate(items_owned_logical = TRUE,
         number_items = if_else(items_owned == "no_listed_items", 0, n())) |>
  pivot_wider(names_from = items_owned,
              values_from = items_owned_logical,
              values_fill = list(items_owned_logical = FALSE)) |>
  ## pivot wider by months_lack_food
  separate_longer_delim(months_lack_food, delim = ";") |>
  mutate(months_lack_food_logical = TRUE,
         number_months_lack_food = if_else(months_lack_food == "none", 0, n())) |>
  pivot_wider(names_from = months_lack_food,
              values_from = months_lack_food_logical,
              values_fill = list(months_lack_food_logical = FALSE))


# --- 4.5 Exporting data ------------------------------------------------------
# write_csv() is the counterpart of read_csv().
# Write generated data to data_output/, never to data/ -- data/ holds the raw
# file and should stay untouched.
write_csv(interviews_plotting, file = "data_output/interviews_plotting.csv")




# =============================================================================
# SECTION 5 -- DATA VISUALISATION WITH ggplot2
# =============================================================================
# Goal: scatter plots, boxplots, barplots, labels, faceting, themes, and saving
# figures.
# -----------------------------------------------------------------------------

library(tidyverse)   # ggplot2 is part of the tidyverse

# --- 5.0 Getting interviews_plotting -----------------------------------------
# THREE WAYS TO GET THE DATA. Use whichever applies to you.

# (a) You completed Section 4 and saved the file:
# interviews_plotting <- read_csv("r_workshop/data_output/interviews_plotting.csv")
interviews_plotting <- read_csv(
  here('r_workshop', "data", "interviews_plotting.csv")
)

# (b) *** IF WE SKIPPED SECTION 4, USE THIS LINE. *** Downloads the finished
#     dataset directly, no tidyr required. (uncomment to run)
# interviews_plotting <- read_csv("https://raw.githubusercontent.com/datacarpentry/r-socialsci/main/episodes/data/interviews_plotting.csv")

# (c) Rebuild it from `interviews` with the dplyr/tidyr code:
## Can be used to load in data from previous lesson!
# interviews_plotting <- interviews |>
#   ## pivot wider by items_owned
#   separate_longer_delim(items_owned, delim = ";") |>
#   replace_na(list(items_owned = "no_listed_items")) |>
#   ## Use of grouped mutate to find number of rows
#   group_by(key_ID) |>
#   mutate(items_owned_logical = TRUE,
#          number_items = if_else(items_owned == "no_listed_items", 0, n())) |>
#   pivot_wider(names_from = items_owned,
#               values_from = items_owned_logical,
#               values_fill = list(items_owned_logical = FALSE)) |>
#   ## pivot wider by months_lack_food
#   separate_longer_delim(months_lack_food, delim = ";") |>
#   mutate(months_lack_food_logical = TRUE,
#          number_months_lack_food = if_else(months_lack_food == "none", 0, n())) |>
#   pivot_wider(names_from = months_lack_food,
#               values_from = months_lack_food_logical,
#               values_fill = list(months_lack_food_logical = FALSE))


# --- 5.1 Other plotting systems in R (for context) ---------------------------
# You will meet these in other people's code. Neither is used further here.
# Base R: quick, minimal code, but fiddly to customise.
plot(interviews_plotting$no_membrs, interviews_plotting$liv_count,
     main = "Base R Scatterplot",
     xlab = "Number of Household Members",
     ylab = "Number of Livestock Owned")

# Lattice: good at multi-panel plots, but the whole plot is one function call
# and cannot easily be modified afterwards.
library(lattice)
xyplot(liv_count ~ no_membrs | village, data = interviews_plotting,
       main = "Lattice Plot: Livestock Count by Household Members",
       xlab = "Number of Household Members",
       ylab = "Number of Livestock Owned")


# --- 5.2 The grammar of ggplot2 ----------------------------------------------
# Every ggplot needs three things:
#   DATA          the data frame (long format works best)
#   AESTHETICS    aes() -- which variables map to x, y, colour, fill, shape...
#   GEOMS         how the values are drawn: geom_point(), geom_bar(), ...
#
# The template:
#   <DATA> |>
#       ggplot(aes(<MAPPINGS>)) +
#       <GEOM_FUNCTION>()
#
# NOTE the two different operators:
#   |>  passes DATA into a function
#   +   adds LAYERS to a plot
# Mixing them up is the single most common ggplot error.

# Build it up one piece at a time.
interviews_plotting |>
    ggplot()                                    # blank canvas

interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items))  # axes, but nothing drawn

interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items)) +
    geom_point()                                  # now we have a plot

# Because + modifies a ggplot object, you can save a base and reuse it:
# Assign plot to a variable
interviews_plot <- interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items))

# Draw the plot as a dot plot
interviews_plot +
    geom_point()

# Anything set inside ggplot() is inherited by every layer. Individual geoms
# can override it with their own aes().

## This is the correct syntax for adding layers
interviews_plot +
    geom_point()

## This will NOT add the new layer and will return an error message
## -- the + must end the PREVIOUS line, not begin the new one.
# interviews_plot
# + geom_point()                                  (do not run)


# --- 5.3 Building plots iteratively: the overplotting problem ----------------
interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items)) +
    geom_point()
# Both variables are whole numbers, so many points sit exactly on top of each
# other and you cannot tell 1 observation from 10. Two fixes:

# FIX 1 -- transparency. alpha runs 0 (invisible) to 1 (solid, the default).
# Overlapping points now render darker.
interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items)) +
    geom_point(alpha = 0.5)

# FIX 2 -- jitter. Adds a small random nudge to each point's position.
# Suitable for INTEGER data. Avoid it for decimal values, where it hides the
# true measurement.
interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items)) +
    geom_jitter()

# Control the amount of nudge with width and height. The default is 40% of the
# data resolution; use 0.1-0.4 for less spread.
interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items)) +
    geom_jitter(alpha = 0.5,
                width = 0.2,
                height = 0.2)

# Setting one fixed colour for all points -- this goes OUTSIDE aes():
interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items)) +
    geom_jitter(alpha = 0.5,
                color = "blue",
                width = 0.2,
                height = 0.2)

# KEY DISTINCTION:
#   inside  aes()  -> MAP a variable to an aesthetic; ggplot picks the colours
#                     and draws a legend
#   outside aes()  -> SET a constant value for every point
# alpha, width and height stay outside because they are the same for all points.
# ggplot2 accepts both `color` and `colour`.
interviews_plotting |>
    ggplot(aes(x = no_membrs, y = number_items)) +
    geom_jitter(aes(color = village), alpha = 0.5, width = 0.2, height = 0.2)
# There is a positive trend between household size and items owned, and it does
# not appear to differ by village.

# Alternative to jittering: geom_count() sizes each point by how many
# observations sit at that coordinate. (uncomment to run)
# interviews_plotting |>
#   ggplot(aes(x = no_membrs, y = number_items, color = village)) +
#   geom_count()


# --- EXERCISE: rooms by village, coloured by wall type -----------------------
interviews_plotting |>
    ggplot(aes(x = village, y = rooms)) +
    geom_jitter(aes(color = respondent_wall_type),
      alpha = 0.5,
        width = 0.2,
        height = 0.2)
# This is not a great display: the villages are hard to tell apart. What plot
# type would show this relationship better? (Boxplots -- see next.)


# --- 5.4 Boxplots ------------------------------------------------------------
# Boxplots show the distribution of a CONTINUOUS variable across the levels of
# a CATEGORICAL one.
interviews_plotting |>
    ggplot(aes(x = respondent_wall_type, y = rooms)) +
    geom_boxplot()

# Layering the raw points on top shows how many observations there are and how
# they are spread. alpha = 0 makes the boxplot fill fully transparent.
interviews_plotting |>
    ggplot(aes(x = respondent_wall_type, y = rooms)) +
    geom_boxplot(alpha = 0) +
    geom_jitter(alpha = 0.5,
        color = "tomato",
        width = 0.2,
        height = 0.2)
# Layers are drawn in the order written, so the boxplot sits BEHIND the points.
# Swap the two geom lines to put it in front.
# Reading it: muddaub and sunbrick houses tend to be smaller than burntbrick.


# --- EXERCISE: violin plot ---------------------------------------------------
# Boxplots hide the SHAPE of a distribution -- a bimodal distribution looks the
# same as a flat one. A violin plot draws the density instead.
interviews_plotting |>
  ggplot(aes(x = respondent_wall_type, y = rooms)) +
  geom_violin(alpha = 0) +
  geom_jitter(alpha = 0.5, color = "tomato")
# You may see a warning that groups with fewer than two data points were
# dropped -- that is the single cement-walled house.


# --- EXERCISE: livestock count by wall type ----------------------------------
interviews_plotting |>
   ggplot(aes(x = respondent_wall_type, y = liv_count)) +
   geom_boxplot(alpha = 0) +
   geom_jitter(alpha = 0.5, width = 0.2, height = 0.2)


# --- EXERCISE: colour those points by irrigation association membership ------
interviews_plotting |>
  ggplot(aes(x = respondent_wall_type, y = liv_count)) +
  geom_boxplot(alpha = 0) +
  geom_jitter(aes(color = memb_assoc), alpha = 0.5, width = 0.2, height = 0.2)


# --- 5.5 Barplots ------------------------------------------------------------
# geom_bar() takes an x variable and COUNTS how often each value occurs.
interviews_plotting |>
    ggplot(aes(x = respondent_wall_type)) +
    geom_bar()

# fill splits each bar by a second variable -- a STACKED bar chart.
interviews_plotting |>
    ggplot(aes(x = respondent_wall_type)) +
    geom_bar(aes(fill = village))

# Stacked bars are hard to compare because only the bottom segment shares a
# baseline. position = "dodge" puts them side by side.
interviews_plotting |>
    ggplot(aes(x = respondent_wall_type)) +
    geom_bar(aes(fill = village), position = "dodge")

# COUNTS vs PROPORTIONS: we sampled different numbers of households per
# village, so raw counts mislead. Calculate percentages first.
# We drop cement walls -- there was only one such house.
percent_wall_type <- interviews_plotting |>
    filter(respondent_wall_type != "cement") |>
    count(village, respondent_wall_type) |>
    group_by(village) |>
    mutate(percent = (n / sum(n)) * 100) |>
    ungroup()

# stat = "identity" tells geom_bar to use the y values as given, rather than
# counting rows itself.
percent_wall_type |>
    ggplot(aes(x = village, y = percent, fill = respondent_wall_type)) +
    geom_bar(stat = "identity", position = "dodge")


# --- EXERCISE: proportion in an irrigation association, by village -----------
percent_memb_assoc <- interviews_plotting |>
  filter(!is.na(memb_assoc)) |>
  count(village, memb_assoc) |>
  group_by(village) |>
  mutate(percent = (n / sum(n)) * 100) |>
  ungroup()

percent_memb_assoc |>
   ggplot(aes(x = village, y = percent, fill = memb_assoc)) +
    geom_bar(stat = "identity", position = "dodge")
# Ruaca had the lowest proportion of members.


# --- 5.6 Labels and titles ---------------------------------------------------
# labs() controls:
#   title     the plot title
#   subtitle  smaller text below the title
#   caption   a caption
#   x, y, fill, color, size ...  the label for any aesthetic in the plot
percent_wall_type |>
    ggplot(aes(x = village, y = percent, fill = respondent_wall_type)) +
    geom_bar(stat = "identity", position = "dodge") +
    labs(title = "Proportion of wall type by village",
         fill = "Type of Wall in Home",
         x = "Village",
         y = "Percent")


# --- 5.7 Faceting ------------------------------------------------------------
# facet_wrap() splits one plot into a panel per level of a variable. This scales
# far better than side-by-side bars once you have many groups.
percent_wall_type |>
    ggplot(aes(x = respondent_wall_type, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    labs(title="Proportion of wall type by village",
         x="Wall Type",
         y="Percent") +
    facet_wrap(~ village)
# Use the "Zoom" button in the RStudio Plots pane to see it full size.

# theme_bw() gives a white background, which usually prints better.
# element_blank() removes an element entirely -- here, the grid.
percent_wall_type |>
    ggplot(aes(x = respondent_wall_type, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    labs(title="Proportion of wall type by village",
         x="Wall Type",
         y="Percent") +
    facet_wrap(~ village) +
    theme_bw() +
    theme(panel.grid = element_blank())

# A harder case: percent of respondents owning each item, faceted BY ITEM.
# Items are spread across many TRUE/FALSE columns and a household can own
# several, so we need across() to repeat the same calculation over many columns.
#   ~             starts an inline formula
#   sum(.x)       counts the TRUEs in the current column (.x is that column)
#   n()           the size of the current group
# The result is wide, so pivot_longer() reshapes it for plotting.
percent_items <- interviews_plotting |>
    group_by(village) |>
    summarize(across(bicycle:no_listed_items, ~ sum(.x) / n() * 100)) |>
    pivot_longer(bicycle:no_listed_items, names_to = "items", values_to = "percent")

percent_items |>
    ggplot(aes(x = village, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    facet_wrap(~ items) +
    theme_bw() +
    theme(panel.grid = element_blank())


# --- 5.8 Themes --------------------------------------------------------------
# Built-in themes change the whole look in one line. Popular ones:
#   theme_bw()       white background
#   theme_minimal()
#   theme_light()
#   theme_void()     strips everything -- a blank slate for custom themes
# Full list: https://ggplot2.tidyverse.org/reference/ggtheme.html
# The ggthemes package adds many more.
#
# EXERCISE: rebuild the previous plot with two different themes. Which do you
# prefer?


# --- 5.9 Customisation and saving --------------------------------------------
# Informative axis labels and a title:
percent_items |>
    ggplot(aes(x = village, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    facet_wrap(~ items) +
    labs(title = "Percent of respondents in each village who owned each item",
         x = "Village",
         y = "Percent of Respondents") +
    theme_bw()

# Larger text throughout -- element_text() sets text properties:
percent_items |>
    ggplot(aes(x = village, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    facet_wrap(~ items) +
    labs(title = "Percent of respondents in each village who owned each item",
         x = "Village",
         y = "Percent of Respondents") +
    theme_bw() +
    theme(text = element_text(size = 16))

# Rotate the x labels so they stop overlapping, and use \n to wrap the title.
#   angle  rotation in degrees
#   hjust  horizontal justification (0 = left, 0.5 = centre, 1 = right)
#   vjust  vertical justification
percent_items |>
    ggplot(aes(x = village, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    facet_wrap(~ items) +
    labs(title = "Percent of respondents in each village \n who owned each item",
         x = "Village",
         y = "Percent of Respondents") +
    theme_bw() +
    theme(axis.text.x = element_text(colour = "grey20", size = 12, angle = 45,
                                     hjust = 0.5, vjust = 0.5),
          axis.text.y = element_text(colour = "grey20", size = 12),
          text = element_text(size = 16))

# Save a theme you like as an object and reuse it on any plot.
# plot.title = element_text(hjust = 0.5) centres the title.
grey_theme <- theme(axis.text.x = element_text(colour = "grey20", size = 12,
                                               angle = 45, hjust = 0.5,
                                               vjust = 0.5),
                    axis.text.y = element_text(colour = "grey20", size = 12),
                    text = element_text(size = 16),
                    plot.title = element_text(hjust = 0.5))

percent_items |>
    ggplot(aes(x = village, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    facet_wrap(~ items) +
    labs(title = "Percent of respondents in each village \n who owned each item",
         x = "Village",
         y = "Percent of Respondents") +
    grey_theme

# SAVING FIGURES. Do NOT use the Export button in the Plots pane -- it saves at
# low resolution, which journals reject and posters make obvious. Use ggsave(),
# which lets you set width, height and dpi.
# Make sure the fig_output/ folder exists (we created it in Section 0).
my_plot <- percent_items |>
    ggplot(aes(x = village, y = percent)) +
    geom_bar(stat = "identity", position = "dodge") +
    facet_wrap(~ items) +
    labs(title = "Percent of respondents in each village \n who owned each item",
         x = "Village",
         y = "Percent of Respondents") +
    theme_bw() +
    theme(axis.text.x = element_text(color = "grey20", size = 12, angle = 45,
                                     hjust = 0.5, vjust = 0.5),
          axis.text.y = element_text(color = "grey20", size = 12),
          text = element_text(size = 16),
          plot.title = element_text(hjust = 0.5))

ggsave("fig_output/name_of_file.png", my_plot, width = 15, height = 10)
# Note: width and height also affect the RELATIVE font size in the saved file.
# If the text looks too big or small in the export, adjust these first.
#
# Useful references:
#   ggplot2 cheat sheet:
#     https://github.com/rstudio/cheatsheets/blob/main/data-visualization-2.1.pdf
#   colour palettes:
#     https://www.cookbook-r.com/Graphs/Colors_(ggplot2)/




# =============================================================================
# SECTION 6 (OPTIONAL) -- GETTING STARTED WITH R MARKDOWN
# =============================================================================
# This episode is not really a .R script topic: R Markdown lives in .Rmd files,
# which interleave narrative text with code chunks and render (knit) to HTML,
# PDF, or Word. The point is reproducibility -- if the data changes, re-knitting
# regenerates every number and figure in the document automatically.
#
# To follow that episode:
#   1. install.packages(c("rmarkdown", "knitr"))   (uncomment to run)
#   2. File > New File > R Markdown... in RStudio
#   3. Press the Knit button
#
# The pieces of an .Rmd file:
#   - a YAML header at the top, between --- lines (title, author, output format)
#   - markdown text for the narrative
#   - code chunks, opened with ```{r} and closed with ```
#   - chunk options such as echo = FALSE (hide the code, show the output) and
#     eval = FALSE (show the code, do not run it)
#
# The code inside those chunks is the same R code as everywhere else in this
# script, so nothing new needs to be added here.
# =============================================================================




# =============================================================================
# SECTION 7 (OPTIONAL) -- PROCESSING JSON DATA
# =============================================================================
# Goal: read JSON into R, deal with NESTED columns, and export to CSV.
#
# JSON is the standard format for web APIs. Each record ("document") is
# self-contained, carrying its own field names, and records in one file need
# not share a structure.
#   Advantages: human readable, self-describing, handles nesting, API standard
#   Drawbacks : more verbose than CSV, harder to flatten into a table
#
# Surveys are naturally nested -- follow-up questions depend on earlier answers
# -- so the SAFI JSON has fields that contain whole data frames.
# -----------------------------------------------------------------------------

# install.packages("jsonlite")     # (uncomment to run if not installed)
library(jsonlite)

# Read straight from the web without downloading (uncomment to run):
# json_data <- read_json(
#   "https://raw.githubusercontent.com/datacarpentry/r-socialsci/main/episodes/data/SAFI.json"
#   )

# Or download the file first -- preferred, so your analysis is reproducible
# offline:
download.file(
  "https://raw.githubusercontent.com/datacarpentry/r-socialsci/main/episodes/data/SAFI.json",
   "data/SAFI.json", mode = "wb")

# Default behaviour: a large, messy list of 131 elements.
json_data <- read_json("data/SAFI.json")

# simplifyVector = TRUE collapses nested lists into vectors and data frames
# wherever it can -- this is what you almost always want.
json_data <- read_json("data/SAFI.json", simplifyVector = TRUE)

# Coerce to a tibble for consistency with the rest of the lesson, then look
# inside. (as_tibble and glimpse come from the tidyverse.)
json_data <- json_data |> as_tibble()
glimpse(json_data)

# 131 rows, 74 columns. Notice some columns are <list> -- they contain data
# frames or vectors rather than single values. With this many columns you do
# not want to hunt for them by eye. where() finds them by predicate:
json_data |>
    select(where(is.list)) |>
    glimpse()

# ALWAYS know what to expect from your data. If it came from an API, read the
# API documentation so you know which fields are nested.

# Access a nested data frame by position. Single [ allows vector indexing;
# double [[ selects exactly one element.
json_data$F_liv[1]

# Or pull out the nested frames for all rows meeting a condition:
json_data$F_liv[which(json_data$C06_rooms == 4)]


# --- 7.1 Writing JSON-derived data to CSV ------------------------------------
# Writing directly does NOT work as you would hope: write_csv() gives no error
# for list columns, but they come back as NA. Confirm it: (uncomment to run)
# write_csv(json_data, "json_data_with_list_columns.csv")
# read_csv("json_data_with_list_columns.csv")

# To keep the contents, FLATTEN the list columns to character. across() with
# where(is.list) applies as.character ONLY to the list columns and leaves every
# other column's type alone.
flattened_json_data <- json_data |>
  mutate(across(where(is.list), as.character))
flattened_json_data

write_csv(flattened_json_data, "data_output/json_data_with_flattened_list_columns.csv")
# CAUTION: reading this CSV back gives you plain character strings. Converting
# them back into lists is painful, so if you need the nesting, keep the data in
# JSON.

# Alternatively, write out an individual nested data frame on its own:
write_csv(json_data$F_liv[[1]], "data_output/F_liv_row1.csv")




# =============================================================================
# END OF SCRIPT
# =============================================================================
# WHAT YOU CAN NOW DO
#   - create and name objects, and call functions with arguments
#   - build vectors, understand type coercion, and subset by index or condition
#   - handle missing data with is.na(), na.rm, na.omit()
#   - read a CSV into a data frame and inspect it
#   - work with factors and reorder or rename their levels
#   - parse and manipulate dates with lubridate
#   - wrangle data with select, filter, mutate, group_by, summarize, arrange,
#     count -- chained together with the pipe
#   - reshape between long and wide with pivot_longer and pivot_wider
#   - build layered plots with ggplot2 and save them at publication resolution
#
# WHERE TO GO NEXT
#   dplyr cheat sheet:
#     https://github.com/rstudio/cheatsheets/blob/main/data-transformation.pdf
#   tidyr cheat sheet:
#     https://github.com/rstudio/cheatsheets/blob/main/tidyr.pdf
#   ggplot2 cheat sheet:
#     https://github.com/rstudio/cheatsheets/blob/main/data-visualization-2.1.pdf
#   RStudio IDE cheat sheet:
#     https://raw.githubusercontent.com/rstudio/cheatsheets/main/rstudio-ide.pdf
#   The lesson itself: https://datacarpentry.github.io/r-socialsci/
# =============================================================================
