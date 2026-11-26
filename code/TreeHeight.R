#!/usr/bin/env Rscript

# Calculate tree heights from horizontal distance and elevation angle.
# Run from the project root: Rscript code/TreeHeight.R

TreeHeight <- function(degrees, distance) {
  radians <- degrees * pi / 180
  distance * tan(radians)
}

# Keep the calculation available when the file is sourced.
# Only run the CSV workflow when executed with Rscript.
main <- function() {
  input_path <- "data/trees.csv"
  output_path <- "results/TreeHts.csv"

  trees <- read.csv(
    input_path,
    check.names = FALSE,
    stringsAsFactors = FALSE
  )

  expected_columns <- c("Species", "Distance.m", "Angle.degrees")

  if (!identical(names(trees), expected_columns)) {
    stop(
      "Incorrect CSV header. Expected: ",
      paste(expected_columns, collapse = ", "),
      call. = FALSE
    )
  }

  for (column in c("Distance.m", "Angle.degrees")) {
    values <- trees[[column]]

    if (!is.numeric(values)) {
      stop(
        "Column '", column, "' must contain numeric values.",
        call. = FALSE
      )
    }

    bad_rows <- which(!is.finite(values))

    if (length(bad_rows) > 0) {
      stop(
        "Invalid ", column, " at CSV line ",
        bad_rows[1] + 1, ": value is missing or non-finite.",
        call. = FALSE
      )
    }
  }

  bad_distance <- which(
    trees$Distance.m <= 0 | trees$Distance.m > 100
  )

  if (length(bad_distance) > 0) {
    i <- bad_distance[1]
    stop(
      "Invalid Distance.m at CSV line ", i + 1,
      ": found ", trees$Distance.m[i],
      "; expected 0 < Distance.m <= 100.",
      call. = FALSE
    )
  }

  bad_angle <- which(
    trees$Angle.degrees <= 0 | trees$Angle.degrees >= 90
  )

  if (length(bad_angle) > 0) {
    i <- bad_angle[1]
    stop(
      "Invalid Angle.degrees at CSV line ", i + 1,
      ": found ", trees$Angle.degrees[i],
      "; expected 0 < Angle.degrees < 90.",
      call. = FALSE
    )
  }

  # Append heights without changing the input column order.
  trees$height_m <- TreeHeight(
    trees$Angle.degrees,
    trees$Distance.m
  )

  dir.create("results", showWarnings = FALSE, recursive = TRUE)

  write.csv(trees, output_path, row.names = FALSE)

  cat("Tree heights saved to:", output_path, "\n")
}

# sys.nframe() is zero when run as a top-level script.
if (sys.nframe() == 0L) {
  main()
}
