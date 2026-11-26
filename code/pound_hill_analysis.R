#!/usr/bin/env Rscript

# ============================================================
# Assignment 3: Pound Hill plant species richness
#
# Question:
# How does mean plant species richness per quadrat vary
# among March, May and October cultivation treatments?
#
# Richness = number of species with Count > 0
# Abundance = total number of individuals counted
#
# Run from the project root:
# Rscript code/pound_hill_analysis.R
#
# Required packages: dplyr, tidyr, ggplot2
# ============================================================


# 1. Load packages --------------------------------------------

library(dplyr)
library(tidyr)
library(ggplot2)


# 2. Set up paths ---------------------------------------------

data_path <- "data/pound_hill_data.csv"
metadata_path <- "data/pound_hill_meta_data.csv"
output_dir <- "results"

if (!file.exists(data_path)) {
  stop("Missing input file: ", data_path, call. = FALSE)
}

if (!file.exists(metadata_path)) {
  stop("Missing metadata file: ", metadata_path, call. = FALSE)
}


# 3. Import raw data and metadata ------------------------------

# The supplied plant data have no conventional header row.
# Read all fields as character to preserve blank count cells.

raw_data <- read.csv(
  data_path,
  header = FALSE,
  stringsAsFactors = FALSE,
  check.names = FALSE,
  colClasses = "character",
  na.strings = character(0)
)

metadata <- read.csv(
  metadata_path,
  sep = ";",
  header = TRUE,
  stringsAsFactors = FALSE,
  colClasses = "character"
)

cat("\nRAW DATA DIMENSIONS\n")
print(dim(raw_data))

cat("\nRAW DATA COLUMN TYPES\n")
str(raw_data)

cat("\nFIRST SIX ROWS OF RAW DATA\n")
print(head(raw_data))

cat("\nMETADATA DIMENSIONS\n")
print(dim(metadata))

cat("\nFIRST SIX ROWS OF METADATA\n")
print(head(metadata))

cat("\nFULL METADATA\n")
print(metadata)


# 4. Transpose and prepare the data ----------------------------

# The supplied table is arranged with variables as rows.
# Transpose it so that each row represents a quadrat.

transposed_data <- as.data.frame(
  t(as.matrix(raw_data)),
  stringsAsFactors = FALSE
)

# The first transposed row contains the variable names.
column_names <- as.character(
  unlist(transposed_data[1, ], use.names = FALSE)
)

if (anyNA(column_names) ||
    any(trimws(column_names) == "") ||
    anyDuplicated(column_names) > 0) {
  stop(
    "Missing or duplicate variable names after transposition.",
    call. = FALSE
  )
}

names(transposed_data) <- column_names

# Remove the row used as column names.
wide_data <- transposed_data[-1, , drop = FALSE]
rownames(wide_data) <- NULL

# Together, these four columns identify a quadrat.
id_columns <- c(
  "Cultivation",
  "Block",
  "Plot",
  "Quadrat"
)

missing_columns <- setdiff(id_columns, names(wide_data))

if (length(missing_columns) > 0) {
  stop(
    "Missing identifier columns: ",
    paste(missing_columns, collapse = ", "),
    call. = FALSE
  )
}

# All other columns represent plant species.
species_columns <- setdiff(names(wide_data), id_columns)

if (length(species_columns) == 0) {
  stop("No species-count columns were found.", call. = FALSE)
}

cat("\nNUMBER OF SPECIES COLUMNS\n")
print(length(species_columns))


# 5. Handle blank species counts -------------------------------

# For the supplied Pound Hill dataset, blank species-count
# cells are treated as observed absences, following the
# dataset-specific interpretation in the practical.
#
# This is not a general rule: in other ecological datasets,
# blank cells may indicate genuinely missing observations.
#
# Only species-count columns are modified.

wide_data[species_columns] <- lapply(
  wide_data[species_columns],
  function(x) {
    x <- trimws(as.character(x))
    x[is.na(x) | x == ""] <- "0"
    x
  }
)


# 6. Reshape from wide to long format --------------------------

long_data <- wide_data %>%
  pivot_longer(
    cols = all_of(species_columns),
    names_to = "Species",
    values_to = "Count"
  ) %>%
  mutate(
    across(all_of(id_columns), ~ trimws(as.character(.x))),
    Species = trimws(Species)
  )

cat("\nLONG-FORMAT DIMENSIONS\n")
print(dim(long_data))

cat("\nFIRST SIX ROWS OF LONG-FORMAT DATA\n")
print(head(long_data))


# 7. Validate the transformed data -----------------------------

# Convert counts to numeric only after blank replacement.
# Non-numeric entries must not be silently interpreted as zero.

long_data$Count <- suppressWarnings(
  as.numeric(long_data$Count)
)

if (anyNA(long_data$Count) ||
    any(!is.finite(long_data$Count))) {
  stop(
    "Species counts contain missing, non-numeric or non-finite values.",
    call. = FALSE
  )
}

if (any(long_data$Count < 0)) {
  stop("Negative species counts were found.", call. = FALSE)
}

if (any(long_data$Count != floor(long_data$Count))) {
  stop("Species counts must be whole numbers.", call. = FALSE)
}

if (anyNA(long_data[id_columns]) ||
    any(vapply(
      long_data[id_columns],
      function(x) any(x == ""),
      logical(1)
    ))) {
  stop("Missing or blank quadrat identifiers.", call. = FALSE)
}

if (anyNA(long_data$Species) ||
    any(long_data$Species == "")) {
  stop("Missing species names were found.", call. = FALSE)
}

# Check treatment names before converting to a factor.
expected_treatments <- c("march", "may", "october")

observed_treatments <- unique(long_data$Cultivation)

if (!setequal(observed_treatments, expected_treatments)) {
  stop(
    "Unexpected or missing cultivation treatments: ",
    paste(observed_treatments, collapse = ", "),
    call. = FALSE
  )
}

# A quadrat is not uniquely identified by "Q1" alone.
# Cultivation, Block, Plot and Quadrat are all required.

number_species <- n_distinct(long_data$Species)

number_quadrats <- long_data %>%
  distinct(across(all_of(id_columns))) %>%
  nrow()

number_plots <- long_data %>%
  distinct(Cultivation, Block, Plot) %>%
  nrow()

cat("\nDATA VALIDATION RESULTS\n")
cat("--------------------------------\n")
cat("Numeric and non-negative counts: PASS\n")
cat("Number of species:", number_species, "\n")
cat("Number of quadrats:", number_quadrats, "\n")
cat("Number of plots:", number_plots, "\n")

if (number_plots != 12) {
  stop(
    "Expected 12 plots, but found ", number_plots,
    call. = FALSE
  )
}

# Check that each quadrat has one count for every species.
quadrat_completeness <- long_data %>%
  count(
    Cultivation, Block, Plot, Quadrat,
    name = "NumberOfSpeciesRecords"
  )

if (any(
  quadrat_completeness$NumberOfSpeciesRecords != number_species
)) {
  stop(
    "Some quadrats have missing or duplicated species records.",
    call. = FALSE
  )
}

quadrats_per_plot <- quadrat_completeness %>%
  count(
    Cultivation, Block, Plot,
    name = "NumberOfQuadrats"
  )

cat("\nQUADRATS PER PLOT\n")
print(quadrats_per_plot, n = Inf)


# 8. Calculate quadrat richness and abundance ------------------

# Richness counts species present, not individuals.
# Abundance sums all individual plant counts.

quadrat_summary <- long_data %>%
  group_by(Cultivation, Block, Plot, Quadrat) %>%
  summarise(
    Richness = sum(Count > 0),
    Abundance = sum(Count),
    .groups = "drop"
  )

stopifnot(nrow(quadrat_summary) == number_quadrats)

cat("\nFIRST SIX QUADRAT SUMMARIES\n")
print(head(quadrat_summary))


# 9. Calculate plot-level means --------------------------------

# Plots are the treatment-level replicates.
# First summarise quadrats within plots so that plots with
# more sampled quadrats do not dominate the comparison.

plot_summary <- quadrat_summary %>%
  group_by(Cultivation, Block, Plot) %>%
  summarise(
    MeanRichness = mean(Richness),
    MeanAbundance = mean(Abundance),
    NumberOfQuadrats = n(),
    .groups = "drop"
  ) %>%
  mutate(
    Cultivation = factor(
      Cultivation,
      levels = expected_treatments
    )
  ) %>%
  arrange(Cultivation, Block, Plot)

if (nrow(plot_summary) != 12) {
  stop(
    "Plot-level summary must contain exactly 12 rows.",
    call. = FALSE
  )
}

if (anyDuplicated(
  plot_summary[c("Cultivation", "Block", "Plot")]
) > 0) {
  stop("Duplicate plots in plot summary.", call. = FALSE)
}

cat("\nPLOT-LEVEL SUMMARY\n")
print(plot_summary, n = Inf)


# 10. Independently check one plot mean ------------------------

# Select the first plot and retrieve its quadrat-level values.
# Compare the arithmetic mean with the stored plot mean.

first_plot <- plot_summary[1, ]

checked_quadrats <- quadrat_summary %>%
  filter(
    Cultivation == as.character(first_plot$Cultivation),
    Block == first_plot$Block,
    Plot == first_plot$Plot
  )

richness_values <- checked_quadrats$Richness
abundance_values <- checked_quadrats$Abundance

expected_richness <- sum(richness_values) /
  length(richness_values)

expected_abundance <- sum(abundance_values) /
  length(abundance_values)

stopifnot(isTRUE(all.equal(
  expected_richness,
  first_plot$MeanRichness
)))

stopifnot(isTRUE(all.equal(
  expected_abundance,
  first_plot$MeanAbundance
)))

cat("\nINDEPENDENT PLOT-LEVEL CHECK\n")
cat("--------------------------------\n")
cat("Cultivation:", as.character(first_plot$Cultivation), "\n")
cat("Block:", first_plot$Block, "\n")
cat("Plot:", first_plot$Plot, "\n")
cat("Quadrat richness values:", richness_values, "\n")
cat("Independent mean richness:", expected_richness, "\n")
cat("Stored mean richness:", first_plot$MeanRichness, "\n")
cat("Quadrat abundance values:", abundance_values, "\n")
cat("Independent mean abundance:", expected_abundance, "\n")
cat("Stored mean abundance:", first_plot$MeanAbundance, "\n")
cat("PASS: Both plot means match independent calculations.\n")


# 11. Summarise treatment-level patterns -----------------------

# Descriptive statistics use the plot means, not pooled
# individual quadrats.

treatment_summary <- plot_summary %>%
  group_by(Cultivation) %>%
  summarise(
    NumberOfPlots = n(),
    MedianRichness = median(MeanRichness),
    SDRichness = sd(MeanRichness),
    MinRichness = min(MeanRichness),
    MaxRichness = max(MeanRichness),
    MedianAbundance = median(MeanAbundance),
    SDAbundance = sd(MeanAbundance),
    MinAbundance = min(MeanAbundance),
    MaxAbundance = max(MeanAbundance),
    .groups = "drop"
  )

cat("\nTREATMENT COMPARISON\n")
print(treatment_summary, n = Inf)


# 12. Create output directory and save tables ------------------

dir.create(
  output_dir,
  showWarnings = FALSE,
  recursive = TRUE
)

richness_output <- file.path(
  output_dir, "pound_hill_plot_richness.csv"
)

abundance_output <- file.path(
  output_dir, "pound_hill_plot_abundance.csv"
)

treatment_output <- file.path(
  output_dir, "pound_hill_treatment_summary.csv"
)

write.csv(
  plot_summary %>%
    select(Cultivation, Block, Plot, MeanRichness),
  richness_output,
  row.names = FALSE
)

write.csv(
  plot_summary %>%
    select(Cultivation, Block, Plot, MeanAbundance),
  abundance_output,
  row.names = FALSE
)

write.csv(
  treatment_summary,
  treatment_output,
  row.names = FALSE
)


# 13. Define botanical plot style ------------------------------

plant_colours <- c(
  "march" = "#7B8FA1",
  "may" = "#D08C60",
  "october" = "#52796F"
)

theme_plant <- function() {
  theme_minimal(base_size = 12) +
    theme(
      plot.title = element_text(
        size = 17,
        face = "bold",
        colour = "#344E41",
        hjust = 0.5,
        margin = margin(b = 10)
      ),
      plot.subtitle = element_text(
        size = 11,
        colour = "#68756D",
        hjust = 0.5,
        margin = margin(b = 20)
      ),
      axis.title.x = element_text(
        size = 12,
        face = "bold",
        colour = "#344E41",
        margin = margin(t = 12)
      ),
      axis.title.y = element_text(
        size = 12,
        face = "bold",
        colour = "#344E41",
        margin = margin(r = 12)
      ),
      axis.text = element_text(
        size = 10,
        colour = "#4A5750"
      ),
      panel.grid.minor = element_blank(),
      panel.grid.major.x = element_blank(),
      panel.grid.major.y = element_line(
        colour = "#E3E8E3",
        linewidth = 0.5
      ),
      panel.background = element_rect(
        fill = "#FAFBF8",
        colour = NA
      ),
      plot.background = element_rect(
        fill = "#FAFBF8",
        colour = NA
      ),
      plot.margin = margin(20, 22, 20, 22)
    )
}


# 14. Create richness figure -----------------------------------

# Each point represents one plot, not one quadrat.
# The boxplots summarise the plot-level distributions.

p_richness <- ggplot(
  plot_summary,
  aes(
    x = Cultivation,
    y = MeanRichness,
    fill = Cultivation,
    colour = Cultivation
  )
) +
  geom_boxplot(
    width = 0.52,
    alpha = 0.45,
    linewidth = 0.8,
    outlier.shape = NA,
    colour = "#344E41"
  ) +
  geom_jitter(
    width = 0.10,
    height = 0,
    size = 3,
    alpha = 0.9
  ) +
  scale_fill_manual(values = plant_colours) +
  scale_colour_manual(values = plant_colours) +
  labs(
    title = "Plant Species Richness at Pound Hill",
    subtitle = "Mean quadrat richness for each plot",
    x = "Cultivation treatment",
    y = "Mean species richness per quadrat"
  ) +
  guides(
    fill = "none",
    colour = "none"
  ) +
  theme_plant()

ggsave(
  file.path(output_dir, "pound_hill_plot_richness.pdf"),
  plot = p_richness,
  width = 8,
  height = 6,
  bg = "#FAFBF8"
)


# 15. Create abundance figure ----------------------------------

p_abundance <- ggplot(
  plot_summary,
  aes(
    x = Cultivation,
    y = MeanAbundance,
    fill = Cultivation,
    colour = Cultivation
  )
) +
  geom_boxplot(
    width = 0.52,
    alpha = 0.45,
    linewidth = 0.8,
    outlier.shape = NA,
    colour = "#344E41"
  ) +
  geom_jitter(
    width = 0.10,
    height = 0,
    size = 3,
    alpha = 0.9
  ) +
  scale_fill_manual(values = plant_colours) +
  scale_colour_manual(values = plant_colours) +
  labs(
    title = "Total Plant Abundance at Pound Hill",
    subtitle = "Mean total plant count per quadrat for each plot",
    x = "Cultivation treatment",
    y = "Mean total plant count per quadrat"
  ) +
  guides(
    fill = "none",
    colour = "none"
  ) +
  theme_plant()

ggsave(
  file.path(output_dir, "pound_hill_plot_abundance.pdf"),
  plot = p_abundance,
  width = 8,
  height = 6,
  bg = "#FAFBF8"
)


# 16. Interpret the results ------------------------------------

# Identify the treatment with the highest median plot richness.
# These descriptions are generated from the observed values,
# rather than assuming the outcome before running the analysis.

highest_richness <- treatment_summary %>%
  arrange(desc(MedianRichness)) %>%
  slice(1)

highest_abundance <- treatment_summary %>%
  arrange(desc(MedianAbundance)) %>%
  slice(1)

most_variable_richness <- treatment_summary %>%
  arrange(desc(SDRichness)) %>%
  slice(1)

cat("\nECOLOGICAL INTERPRETATION\n")
cat("--------------------------------\n")

cat(
  "Highest median plot-level richness:",
  as.character(highest_richness$Cultivation),
  "(median =", highest_richness$MedianRichness, ").\n"
)

cat(
  "Greatest variation in plot-level richness:",
  as.character(most_variable_richness$Cultivation),
  "(SD =", round(most_variable_richness$SDRichness, 2), ").\n"
)

cat(
  "Highest median plot-level abundance:",
  as.character(highest_abundance$Cultivation),
  "(median =", highest_abundance$MedianAbundance, ").\n"
)

if (as.character(highest_richness$Cultivation) !=
    as.character(highest_abundance$Cultivation)) {
  cat(
    "The treatment with the highest median richness differs ",
    "from the treatment with the highest median abundance.\n",
    sep = ""
  )
} else {
  cat(
    "The same treatment has the highest median richness ",
    "and abundance, although these measure different ",
    "ecological properties.\n",
    sep = ""
  )
}

cat(
  "These descriptive patterns do not establish that ",
  "cultivation timing caused the differences. ",
  "Treatment allocation, randomisation, blocking and ",
  "appropriate statistical analysis would be needed ",
  "to assess a causal treatment effect.\n",
  sep = ""
)


# 17. Final checks and completion message ---------------------

expected_outputs <- c(
  richness_output,
  abundance_output,
  treatment_output,
  file.path(output_dir, "pound_hill_plot_richness.pdf"),
  file.path(output_dir, "pound_hill_plot_abundance.pdf")
)

if (!all(file.exists(expected_outputs))) {
  stop("One or more expected output files were not created.")
}

cat("\nANALYSIS COMPLETED SUCCESSFULLY\n")
cat("--------------------------------\n")
cat("Saved outputs:\n")
cat(paste0("- ", expected_outputs, collapse = "\n"), "\n")


# Interpretation:
# May cultivation had the highest median plot-level mean species
# richness (9.80 species per quadrat), compared with March (7.45)
# and October (6.90); variation among plots was similar across
# treatments, with richness SDs ranging from 1.77 to 1.84.
#
# October cultivation had the highest median plot-level mean
# abundance (178.00 individuals per quadrat), compared with May
# (143.47) and March (133.58), demonstrating that higher plant
# abundance does not necessarily correspond to higher richness.
#
# These descriptive differences do not establish that cultivation
# timing caused the observed patterns; information on treatment
# allocation, randomisation and blocking, together with appropriate
# statistical analysis, would be needed to evaluate causal effects.
