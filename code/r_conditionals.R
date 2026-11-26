
# ==================================================
# r_conditionals.R
# Purpose: Demonstrate functions with conditionals
# Run: Rscript code/r_conditionals.R
# ==================================================


# 1. Check whether an integer is even or odd

is.even <- function(n) {

    if (n %% 2 == 0) {
        return(paste(n, "is even!"))
    } else {
        return(paste(n, "is odd!"))
    }
}

print(is.even(6))
print(is.even(3))


# 2. Demonstrate a default function argument
# If no argument is supplied, n defaults to 2

is.even.default <- function(n = 2) {
    return(is.even(n))
}

print(is.even.default())
print(is.even.default(6))
print(is.even.default(n = 3))


# 3. Demonstrate required and optional arguments
# Tree height is required, but decimal places default to 2

report_height <- function(height_m, digits = 2) {
    return(round(height_m, digits = digits))
}

print(report_height(8.678))
print(report_height(8.678, digits = 1))


# 4. Check whether a number is a power of two

is.power2 <- function(n) {

    # This example considers positive integer powers of two
    if (n < 1 || n %% 1 != 0) {
        return(paste(n, "is not a power of 2!"))
    }

    if (log2(n) %% 1 == 0) {
        return(paste(n, "is a power of 2!"))
    } else {
        return(paste(n, "is not a power of 2!"))
    }
}

print(is.power2(4))
print(is.power2(5))


# 5. Check whether an integer is prime

is.prime <- function(n) {

    # Prime numbers must be positive integers greater than 1
    if (n < 0 || n %% 1 != 0) {
        return(paste(n, "is not a prime!"))
    } else if (n == 0) {
        return(paste(n, "is a zero!"))
    } else if (n == 1) {
        return(paste(n, "is just a unit!"))
    } else if (n == 2) {
        return(paste(n, "is a prime!"))
    }

    # Generate possible divisors between 2 and n - 1
    ints <- 2:(n - 1)

    # A prime number has no divisors other than 1 and itself
    if (all(n %% ints != 0)) {
        return(paste(n, "is a prime!"))
    } else {
        return(paste(n, "is a composite!"))
    }
}

print(is.prime(3))
print(is.prime(4))
print(is.prime(7))
