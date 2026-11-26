
# ==================================================
# control_flow.R
# Purpose: Demonstrate basic control flow tools in R
# Run: Rscript code/control_flow.R
# ==================================================


# 1. If-else statement
# Execute different statements depending on a logical value

a <- TRUE

if (a) {
    print("a is TRUE")
} else {
    print("a is FALSE")
}


# 2. If statement using a random number
# Generate a random number between 0 and 1

set.seed(42)
z <- runif(1)

print(z)

if (z <= 0.5) {
    print("Less than or equal to a half")
}


# 3. For loop over a sequence of numbers
# Calculate the square of each integer from 1 to 10

for (i in 1:10) {
    j <- i * i
    print(paste(i, "squared is", j))
}


# 4. For loop over a vector of species names
# Print each species name separately

birds <- c(
    "Heliodoxa rubinoides",
    "Boissonneaua jardini",
    "Sula nebouxii"
)

for (species in birds) {
    print(paste("The species is", species))
}


# 5. For loop using a pre-existing vector
# Iterate through each element of a character vector

v1 <- c("a", "bc", "def")

for (i in v1) {
    print(i)
}


# 6. While loop
# Calculate squares until the counter reaches 10

i <- 0

while (i < 10) {
    i <- i + 1
    print(i^2)
}
