#!/usr/bin/env Rscript
# Description: Validate, deduplicate and summarise biological observations.
# Usage: Rscript code/observations_practice.R
# Dependencies: Base R
# Input: Observation CSV files in data/
# Output: Site summaries and a bar plot in results/


# 1. Read and validate observations ----------------------------------------

read_observations <- function(path) {

    # Read all columns as character before converting counts
    observations <- read.csv(
        path,
        colClasses = "character",
        na.strings = "",
        check.names = FALSE
    )

    # Check that the required columns are present in the correct order
    expected_columns <- c("site", "date", "count")

    if (!identical(names(observations), expected_columns)) {
        stop(paste(path, ": expected columns site, date and count"))
    }

    # Check for missing or empty site and date values
    for (column in c("site", "date")) {
        invalid <- which(
            is.na(observations[[column]]) |
            trimws(observations[[column]]) == ""
        )

        if (length(invalid) > 0) {
            stop(sprintf(
                "%s: CSV line %d, column '%s': missing value",
                path, invalid[1] + 1, column
            ))
        }
    }

    # Validate non-missing counts before converting to integers
    invalid_counts <- which(
        !is.na(observations$count) &
        !grepl("^(0|[1-9][0-9]*)$", observations$count)
    )

    if (length(invalid_counts) > 0) {
        i <- invalid_counts[1]

        stop(sprintf(
            paste0(
                "%s: CSV line %d, column 'count': found '%s'; ",
                "expected an empty field or a non-negative integer."
            ),
            path, i + 1, observations$count[i]
        ))
    }

    # Convert validated counts into integers
    counts <- suppressWarnings(as.integer(observations$count))

    # Reject values outside R's integer range
    if (any(!is.na(observations$count) & is.na(counts))) {
        stop(paste(path, ": count exceeds the supported integer range"))
    }

    observations$count <- counts

    return(observations)
}


# 2. Deduplicate and summarise observations --------------------------------

summarise_observations <- function(data) {

    # Remove exact duplicate rows to avoid double-counting
    data <- unique(data)

    # Identify the unique sites
    sites <- sort(unique(data$site))

    # Initialise the summary data frame
    results <- data.frame(
        site = sites,
        total_known = rep(NA_real_, length(sites)),
        missing_count = integer(length(sites))
    )

    # Calculate the total known counts and missing observations
    for (i in seq_along(sites)) {

        counts <- data$count[data$site == sites[i]]

        results$missing_count[i] <- sum(is.na(counts))

        # Missing observations are not equivalent to observed zeros.
        # If every count is missing, the total must remain NA.
        if (all(is.na(counts))) {
            results$total_known[i] <- NA_real_
        } else {
            results$total_known[i] <- sum(counts, na.rm = TRUE)
        }
    }

    return(results)
}


# 3. Import and inspect the ordinary dataset -------------------------------

observations <- read_observations(
    "data/bootcamp_observations.csv"
)

str(observations)
print(observations)


# 4. Summarise the observations -------------------------------------------

site_summary <- summarise_observations(observations)

print(site_summary)


# 5. Test the expected results

site_a <- site_summary[site_summary$site == "A", ]
site_b <- site_summary[site_summary$site == "B", ]

stopifnot(
    nrow(site_summary) == 2,

    nrow(site_a) == 1,
    site_a$total_known == 2,
    site_a$missing_count == 1,

    nrow(site_b) == 1,
    site_b$total_known == 0,
    site_b$missing_count == 0
)

message("Ordinary observation tests passed.")


# 6. Test the boundary dataset --------------------------------------------

boundary_observations <- read_observations(
    "data/bootcamp_observations_boundary.csv"
)

boundary_summary <- summarise_observations(
    boundary_observations
)

print(boundary_summary)

site_c <- boundary_summary[boundary_summary$site == "C", ]
site_d <- boundary_summary[boundary_summary$site == "D", ]

stopifnot(
    nrow(boundary_summary) == 2,
    !anyDuplicated(boundary_summary$site),

    nrow(site_c) == 1,
    is.na(site_c$total_known),
    site_c$missing_count == 2,

    nrow(site_d) == 1,
    site_d$total_known == 0,
    site_d$missing_count == 0
)

# Additional boundary tests with known expected results

boundary_test <- data.frame(
    site = c("X", "X", "X", "Y", "Z"),
    date = c("2026-01-01", "2026-01-01", "2026-01-02",
             "2026-01-01", "2026-01-01"),
    count = c(2L, 2L, 2L, 0L, NA_integer_)
)

boundary_test_summary <- summarise_observations(boundary_test)

stopifnot(
    boundary_test_summary$total_known[1] == 4,
    boundary_test_summary$total_known[2] == 0,
    is.na(boundary_test_summary$total_known[3]),
    boundary_test_summary$missing_count[3] == 1
)

message("Boundary observation tests passed.")


# 7. Test invalid input ---------------------------------------------------

invalid_result <- tryCatch(
    read_observations("data/bootcamp_observations_invalid.csv"),
    error = function(e) e
)

# Confirm that the invalid dataset fails for the expected reason
stopifnot(
    inherits(invalid_result, "error"),
    grepl("found '-1'", conditionMessage(invalid_result), fixed = TRUE)
)

message("Expected validation error: ", conditionMessage(invalid_result))
message("Invalid observation test passed.")


# 8. Save the summary table ------------------------------------------------

dir.create("results", showWarnings = FALSE, recursive = TRUE)

write.csv(
    site_summary,
    "results/observations_summary.csv",
    row.names = FALSE
)


# 9. Create and save a base-R figure ---------------------------------------

pdf(
    "results/observations_summary.pdf",
    width = 7,
    height = 5
)

par(mar = c(6, 4, 4, 2))

barplot(
    site_summary$total_known,
    names.arg = site_summary$site,
    col = "steelblue",
    xlab = "Site",
    ylab = "Total known count",
    main = "Known observations by site",
    ylim = c(0, max(c(1, site_summary$total_known), na.rm = TRUE) * 1.2)
)

# Explicitly identify sites where every observation is missing
missing_sites <- site_summary$site[
    is.na(site_summary$total_known)
]

if (length(missing_sites) > 0) {
    mtext(
        paste(
            "All observations missing at site:",
            paste(missing_sites, collapse = ", ")
        ),
        side = 1,
        line = 4,
        cex = 0.8
    )
}

dev.off()

message("All observation tests passed.")
message("Results saved in results/.")


# 10. Interpretation ------------------------------------------------------

# Missing counts represent unknown observations, whereas zero means
# that sampling occurred but no individuals were recorded.
#
# Exact duplicate rows are removed before calculating totals to
# prevent double-counting. Identical counts on different dates
# are retained because they represent separate observations.
#
# sum(..., na.rm = TRUE) returns zero when all values are missing.
# Therefore, an explicit check is required to preserve NA for
# sites with no observed counts.
#
# Input validation is performed before integer conversion to avoid
# silently accepting invalid counts.
#
# These biological and data-processing decisions should remain
# consistent between R and Python, although the implementation
# differs between the two languages.