
# ==================================================
# try.R
# Purpose: Demonstrate error handling using try() in R
# Run: Rscript code/try.R
# ==================================================


# Define a function that samples from a population
doit <- function(x) {

    # Sample with replacement
    temp_x <- sample(x, replace = TRUE)

    # Calculate the mean only if sufficient unique
    # values have been sampled
    if (length(unique(temp_x)) > 30) {
        print(paste("Mean of this sample was:",
                    mean(temp_x)))
    } else {
        stop("Insufficient unique values to calculate the mean.")
    }
}


# Generate a reproducible synthetic population
set.seed(1345)

popn <- rnorm(50)


# Plot the population distribution
# Save the histogram in the results directory
dir.create("results", showWarnings = FALSE,
           recursive = TRUE)

pdf("results/try_population_histogram.pdf")

hist(popn,
     main = "Distribution of simulated population",
     xlab = "Population values")

dev.off()


# Sampling without error handling
# This is commented out because a failed iteration
# would terminate the script.
# lapply(1:15, function(i) doit(popn))


# 1. Catch errors using try() within lapply()

cat("\nSampling using lapply():\n")

result <- lapply(1:15, function(i) {
    try(doit(popn), silent = FALSE)
})

# Inspect the results
print(class(result))
print(result)


# 2. Catch errors using try() within a for loop

cat("\nSampling using a for loop:\n")

# Preallocate a list to store all 15 results
result_loop <- vector("list", 15)

for (i in 1:15) {
    result_loop[[i]] <- try(doit(popn),
                            silent = FALSE)
}

# Inspect the results
print(result_loop)


# 3. Summarise successful and failed iterations

failed_lapply <- vapply(
    result, inherits, logical(1), "try-error"
)

failed_loop <- vapply(
    result_loop, inherits, logical(1), "try-error"
)

cat("\nlapply() summary:\n")
cat("Successful iterations:", sum(!failed_lapply), "\n")
cat("Failed iterations:", sum(failed_lapply), "\n")

cat("\nFor loop summary:\n")
cat("Successful iterations:", sum(!failed_loop), "\n")
cat("Failed iterations:", sum(failed_loop), "\n")


# 4. Verify that all iterations were completed

stopifnot(length(result) == 15)
stopifnot(length(result_loop) == 15)

cat("\nAll 15 iterations completed in both methods.\n")
