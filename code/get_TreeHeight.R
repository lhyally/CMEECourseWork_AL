
#!/usr/bin/env Rscript

# Generalised tree-height calculation.
# Usage: Rscript code/get_TreeHeight.R data/trees.csv

args <- commandArgs(trailingOnly = TRUE)

if (length(args) != 1) {
  stop(
    "Expected exactly one CSV path. Usage: ",
    "Rscript code/get_TreeHeight.R <input.csv>",
    call. = FALSE
  )
}

input_path <- args[1]

if (!file.exists(input_path) || dir.exists(input_path)) {
  stop("Input file does not exist: ", input_path, call. = FALSE)
}

if (file.access(input_path, mode = 4) != 0) {
  stop("Input file is not readable: ", input_path, call. = FALSE)
}

if (!grepl("\\.csv$", basename(input_path), ignore.case = TRUE)) {
  stop("Input filename must end in .csv.", call. = FALSE)
}

trees <- tryCatch(
  read.csv(
    input_path,
    check.names = FALSE,
    stringsAsFactors = FALSE
  ),
  error = function(e) {
    stop("Unable to read input CSV: ", conditionMessage(e),
         call. = FALSE)
  }
)

expected_columns <- c("Species", "Distance.m", "Angle.degrees")

if (!identical(names(trees), expected_columns)) {
  stop(
    "Incorrect CSV header. Expected exactly: ",
    paste(expected_columns, collapse = ", "),
    call. = FALSE
  )
}

# Validate both measurements before calculating any heights.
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

TreeHeight <- function(degrees, distance) {
  radians <- degrees * pi / 180
  distance * tan(radians)
}

# The temporary browser() breakpoint used during debugging
# has been removed from the final workflow.
trees$height_m <- TreeHeight(
  trees$Angle.degrees,
  trees$Distance.m
)

input_stem <- sub(
  "\\.csv$", "", basename(input_path), ignore.case = TRUE
)

output_path <- file.path(
  "results", paste0(input_stem, "_treeheights.csv")
)

# Check the destination before writing anything.
normal_input <- normalizePath(input_path, mustWork = TRUE)
normal_output <- normalizePath(output_path, mustWork = FALSE)

if (identical(normal_input, normal_output)) {
  stop("Refusing to overwrite the input file.", call. = FALSE)
}

dir.create("results", showWarnings = FALSE, recursive = TRUE)

write.csv(trees, output_path, row.names = FALSE)

cat("Tree heights saved to:", output_path, "\n")
