
library(tidyverse)

grades <- read_csv("independent-samples.csv")
grades
grades <- gather(grades, Engineering, Management,
                 key = "course",
                 value = "grades")
grades

#grades grouped by course
# mu = -4; is the difference between the two mean test -4
ind.t.test <- t.test(grades~course, data = grades, mu = -4)
ind.t.test

# to make the code not to run Welch's t test you put: var.equal = TRUE
# a minus sign on the t test means that the true value of the difference is smaller than the hypothesised value
# since our value was a negative number, it indicates a larger negative number
# thus a larger absolute value of the number.