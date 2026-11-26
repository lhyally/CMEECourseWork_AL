# CMEE Bootcamp Coursework Portfolio

## 1. Project Overview

This repository contains coursework and practical exercises completed during the Computational Methods in Ecology and Evolution (CMEE) Bootcamp at Imperial College London.

The portfolio demonstrates the application of computational tools to biological and ecological problems using UNIX, Bash, Python and R. It includes revised work from Assignments 1–3, in-class practice scripts, automated tests and the associated input datasets.

The coursework covers:

- UNIX commands and biological sequence processing.
- Shell scripting and file conversion.
- Python programming, control flow and data validation.
- Automated testing and error handling.
- R programming and statistical computing.
- Ecological data cleaning, manipulation and visualisation.
- Reproducible computational workflows.
- Version control using Git and GitHub.

The assessed practicals have been revised in response to formative feedback, with particular attention to functional correctness, code readability, input validation, project-relative paths, documentation and reproducibility.

---

## 2. Software Requirements and Dependencies

### Required software

| Software | Purpose |
|---|---|
| UNIX-compatible terminal | Command-line operations |
| Bash | Shell scripting and automation |
| Python 3 | Python programming and automated testing |
| R | Data analysis, statistical computing and visualisation |
| Git | Version control |
| ImageMagick | TIFF-to-PNG image conversion, if used by the conversion script |

Standard UNIX utilities used throughout the coursework include `awk`, `grep`, `sed`, `tr`, `wc`, `head`, `tail`, `cat` and `cut`.

### Python dependencies

The assessed Python practical uses the Python standard library, including:

- `csv`
- `pathlib`
- `math`
- `re`
- `sys`

No additional Python packages are required for the assessed Silwood tree survey practical.

### R dependencies

The R data manipulation and visualisation exercises use:

- `dplyr`
- `tidyr`
- `ggplot2`

These packages can be installed by running the following in an R session:

```r
install.packages(c("dplyr", "tidyr", "ggplot2"))
```

### Image conversion

If ImageMagick is required and is not installed, it can be installed on macOS using Homebrew:

```bash
brew install imagemagick
```

### Checking software availability

```bash
bash --version
python3 --version
Rscript --version
git --version
magick --version
```

Check the required R packages:

```bash
Rscript -e 'library(dplyr); library(tidyr); library(ggplot2)'
```

---

## 3. Project Directory Structure

```text
CMEECourseWork/
├── README.md
├── .gitignore
│
├── code/
│   ├── unixPrac1.txt
│   ├── tabtocsv.sh
│   ├── csvtospace.sh
│   ├── clean_silwood_trees.py
│   ├── test_silwood_trees.py
│   ├── TreeHeight.R
│   ├── get_TreeHeight.R
│   ├── run_get_TreeHeight.sh
│   ├── pound_hill_analysis.R
│   │
│   ├── variables.sh
│   ├── MyExampleScript.sh
│   ├── boilerplate.sh
│   ├── CheckLabel.sh
│   ├── CountLines.sh
│   ├── ConcatenateTwoFiles.sh
│   ├── tiff2_png.sh
│   │
│   ├── loops.py
│   ├── cfexercises1.py
│   ├── cfexercises2.py
│   ├── MyExampleScript.py
│   ├── boilerplate.py
│   ├── using_name.py
│   ├── sysargv.py
│   ├── control_flow.py
│   ├── test_control_flow.py
│   ├── observations_practice.py
│   ├── test_observations_practice.py
│   ├── debugme.py
│   │
│   ├── basic_io.R
│   ├── boilerplate.R
│   ├── control_flow.R
│   ├── r_conditionals.R
│   ├── break.R
│   ├── next.R
│   ├── try.R
│   ├── browse.R
│   ├── observations_practice.R
│   ├── data_wrang.R
│   └── data_wrang_tidy.R
│
├── data/
│   ├── fasta/
│   │   ├── 407228326.fasta
│   │   ├── 407228412.fasta
│   │   └── e_coli.fasta
│   │
│   ├── temperatures/
│   │   ├── 1800.csv
│   │   ├── 1801.csv
│   │   ├── 1802.csv
│   │   └── 1803.csv
│   │
│   ├── bootcamp_observations.csv
│   ├── bootcamp_observations_boundary.csv
│   ├── bootcamp_observations_invalid.csv
│   ├── ecol_archives_e_089_51_d_1.csv
│   ├── pound_hill_data.csv
│   ├── pound_hill_meta_data.csv
│   ├── silwood_trees_metadata.md
│   ├── silwood_trees_raw.csv
│   ├── spawannxs.txt
│   ├── tab-example.tsv
│   └── trees.csv
│
└── results/
    └── .gitkeep
```

The directory tree lists the required portfolio scripts and principal input datasets.

### Directory descriptions

| Directory or file | Description |
|---|---|
| `code/` | Assessed practical scripts, in-class exercises and automated tests. |
| `data/` | Supplied biological and ecological datasets, metadata and reusable test inputs. |
| `results/` | Generated datasets, summaries, converted files and figures. |
| `README.md` | Project documentation, execution instructions and testing information. |
| `.gitignore` | Rules excluding generated outputs, temporary files and local environment files from version control. |

The `results/` directory contains a `.gitkeep` placeholder so that the directory is retained when the repository is cloned without committing generated results.

A local `sandbox/` directory may be used for exploratory work and disposable test files. This directory is excluded from version control.

Unless explicitly stated otherwise, all commands in this README should be executed from the project root.

---

## 4. Assignment 1 — UNIX and Shell Scripting

### 4.1 FASTA Sequence Analysis

**Script:** `code/unixPrac1.txt`

#### Objective

This practical demonstrates the use of UNIX commands to inspect and summarise biological sequence data stored in FASTA format.

The exercise involves:

- Counting lines in FASTA files.
- Extracting nucleotide sequences while excluding FASTA headers.
- Calculating total sequence length.
- Counting occurrences of a specified nucleotide motif.
- Calculating the ratio of adenine and thymine to guanine and cytosine.

#### Input files

```text
data/fasta/407228326.fasta
data/fasta/407228412.fasta
data/fasta/e_coli.fasta
```

#### Running the exercise

Inspect the commands and explanations:

```bash
cat code/unixPrac1.txt
```

The commands in `unixPrac1.txt` use paths relative to the `code/` directory. From the project root, enter:

```bash
cd code
```

Execute each numbered command in `unixPrac1.txt` individually.

For example, count the newline-terminated lines in the supplied FASTA files:

```bash
wc -l ../data/fasta/*.fasta
```

After completing the exercise, return to the project root:

```bash
cd ..
```

#### Outputs

The commands print their results directly to the terminal. No permanent output files are required.

#### Methodological considerations

FASTA files contain header lines beginning with `>`, followed by nucleotide sequences that may be distributed across multiple lines.

Sequence lines must therefore be joined before searching for nucleotide motifs that could span line boundaries.

Ambiguous nucleotide symbols are retained during sequence reconstruction to avoid creating artificial motif matches by joining nucleotides that were not originally adjacent.

The `wc -l` command counts newline characters rather than necessarily counting all visually displayed lines. A file without a terminal newline may therefore have a reported line count that is one less than its displayed number of lines.

The nucleotide ratio is calculated as:

$$
(A + T) / (G + C)
$$

Only the four standard nucleotide bases contribute to this calculation.

#### Revisions following formative feedback

- Replaced the incorrect FASTA input files with the datasets specified in the practical instructions.
- Revised the commands to operate on the appropriate input files.
- Improved explanations of FASTA headers, wrapped sequence lines and ambiguous nucleotide symbols.
- Clarified the interpretation of `wc -l` when files lack terminal newline characters.
- Revised motif counting to account for sequence-line boundaries.
- Included a command that calculates and prints the nucleotide ratio directly.
- Retained one single-line UNIX command for each numbered answer.

#### Verification

The following checks are used to verify the exercise:

- Confirm that all three required FASTA files are present.
- Compare line counts with the file structure.
- Confirm that FASTA headers are excluded from sequence calculations.
- Check that joining sequence lines preserves ambiguous nucleotide symbols.
- Verify that motif counting includes matches spanning original line boundaries.
- Confirm that the nucleotide ratio is calculated from the appropriate base counts.

---

### 4.2 Tab-Separated to Comma-Separated File Conversion

**Script:** `code/tabtocsv.sh`

#### Objective

Convert a tab-separated text file into a comma-separated file using shell scripting.

#### Input file

```text
data/tab-example.tsv
```

#### Running the script

From the project root:

```bash
bash code/tabtocsv.sh data/tab-example.tsv
```

#### Output file

```text
results/tab-example.tsv.csv
```

Inspect the generated file:

```bash
cat results/tab-example.tsv.csv
```

#### Revisions following formative feedback

- Added command-line argument validation.
- Added checks for missing or unreadable input files.
- Quoted file paths to support filenames containing spaces.
- Used project-relative paths.
- Created the results directory automatically when required.
- Improved conversion error handling.
- Added explanatory comments.

#### Verification

Check that the tab delimiters have been replaced with commas and that the original records are preserved.

Test the behaviour when no input is supplied:

```bash
bash code/tabtocsv.sh
```

Test a nonexistent input file:

```bash
bash code/tabtocsv.sh data/nonexistent.tsv
```

Invalid invocations should produce an informative error message and terminate unsuccessfully.

---

### 4.3 Comma-Separated to Space-Separated File Conversion

**Script:** `code/csvtospace.sh`

#### Objective

Convert comma-separated text files into space-separated text files using standard UNIX utilities.

#### Input files

```text
data/temperatures/1800.csv
data/temperatures/1801.csv
data/temperatures/1802.csv
data/temperatures/1803.csv
```

#### Running the script

Convert an individual file:

```bash
bash code/csvtospace.sh data/temperatures/1800.csv
```

Convert all four temperature datasets:

```bash
for file in data/temperatures/180{0..3}.csv
do
    bash code/csvtospace.sh "$file"
done
```

#### Output files

```text
results/1800.csv.txt
results/1801.csv.txt
results/1802.csv.txt
results/1803.csv.txt
```

Inspect the converted output:

```bash
head results/1800.csv.txt
```

Compare the number of lines before and after conversion:

```bash
wc -l data/temperatures/1800.csv results/1800.csv.txt
```

#### Revisions following formative feedback

- Improved input argument checking.
- Added checks for missing and unreadable files.
- Used quoted variables to improve file-path handling.
- Ensured that generated files are written to `results/`.
- Improved comments and conversion error handling.

#### Verification

The converted files should retain the original records while replacing comma delimiters with spaces.

The conversion scripts perform simple delimiter replacement and are intended for the supplied teaching datasets rather than general-purpose parsing of complex quoted CSV or TSV files.

Test missing and invalid inputs:

```bash
bash code/csvtospace.sh
bash code/csvtospace.sh data/nonexistent.csv
```

Rerunning the conversion with the same input should reproduce the same output.

---

## 5. Assignment 2 — Python Data Validation and Testing

### 5.1 Silwood Tree Survey Data Cleaning

**Script:** `code/clean_silwood_trees.py`

#### Objective

Develop a reproducible Python workflow to validate, clean and summarise a synthetic ecological tree survey dataset.

The script separates valid observations from invalid records, records the reasons for rejection and summarises accepted oak observations.

#### Input files

```text
data/silwood_trees_raw.csv
data/silwood_trees_metadata.md
```

The metadata provides the validation rules and definitions used to interpret the survey records.

#### Running the script

```bash
python3 code/clean_silwood_trees.py
```

#### Output files

```text
results/silwood_trees_clean.csv
results/silwood_tree_issues.csv
results/oak_species_counts.csv
```

| Output | Description |
|---|---|
| `silwood_trees_clean.csv` | Validated and standardised survey records. |
| `silwood_tree_issues.csv` | Rejected observations and associated validation issues. |
| `oak_species_counts.csv` | Counts of accepted oak observations by species. |

#### Data validation

The script validates:

- Required CSV column names.
- Record identifier format.
- Duplicate record identifiers.
- Recognised survey locations.
- Valid genus and species combinations.
- Numeric distance measurements.
- Numeric angle measurements.
- Missing and non-finite numeric values.
- Biologically and methodologically appropriate measurement ranges.

Valid distances must satisfy:

$$
0 < distance_m <= 100
$$

Valid angles must satisfy:

$$
0 < angle degrees < 90
$$

Accepted records are standardised and sorted by record identifier. Invalid observations are retained in a separate issues file rather than being silently discarded.

#### Oak species summary

Accepted observations belonging to the genus `Quercus` are grouped by species.

The expected oak summary for the supplied dataset is:

| Species | Count |
|---|---:|
| Quercus petraea | 4 |
| Quercus robur | 4 |

Inspect the generated files:

```bash
head results/silwood_trees_clean.csv
head results/silwood_tree_issues.csv
cat results/oak_species_counts.csv
```

#### Revisions following formative feedback

- Improved the separation of data loading, validation, processing, summarisation and output writing.
- Improved validation of record identifiers and duplicate records.
- Added checks for invalid and non-finite numeric measurements.
- Improved standardisation of locations and taxonomic names.
- Recorded explicit reasons for rejected observations.
- Improved reproducibility through project-relative paths.
- Ensured that the results directory is created automatically.
- Added automated tests covering normal, boundary and invalid inputs.

---

### 5.2 Automated Python Tests

**Script:** `code/test_silwood_trees.py`

#### Objective

Verify the correctness of the individual functions and overall behaviour of the Silwood tree survey cleaning workflow.

#### Running the tests

```bash
python3 code/test_silwood_trees.py
```

The tests cover:

- Numeric conversion.
- Missing and non-finite values.
- Valid and invalid record identifiers.
- Duplicate identifiers.
- Location standardisation.
- Taxonomic validation.
- Distance and angle boundaries.
- Acceptance and rejection of records.
- Oak species summarisation.
- CSV output writing.

The automated Silwood tree survey tests completed successfully during development, producing:

```text
All Silwood tree survey tests passed.
```

These tests should be rerun after subsequent code changes and in a fresh clone of the repository.

---

## 6. Assignment 3 — R Programming and Ecological Data Analysis

### 6.1 Tree Height Calculation

**Script:** `code/TreeHeight.R`

#### Objective

Calculate tree height from the horizontal distance between the observer and the tree and the angle of elevation to the top of the tree.

#### Input file

```text
data/trees.csv
```

The input dataset contains the following columns:

```text
Species
Distance.m
Angle.degrees
```

#### Calculation

Tree height is estimated using trigonometry:

$$
Height = Distance × tan(Angle)
$$

Because R's trigonometric functions require angles in radians, the angle is converted from degrees:

$$
Radians = Degrees × π / 180
$$

The calculation is implemented in a reusable function:

```r
TreeHeight(degrees, distance)
```

#### Running the script

```bash
Rscript code/TreeHeight.R
```

#### Output file

```text
results/TreeHts.csv
```

The output retains the original columns and appends the calculated tree height as `height_m`.

#### Verification

Inspect the output:

```bash
head results/TreeHts.csv
wc -l results/TreeHts.csv
```

The supplied dataset contains 120 observations. The output should therefore contain 120 data rows and one header row.

The function can also be tested independently in R:

```r
source("code/TreeHeight.R")

TreeHeight(45, 8)
```

The expected height is 8 metres because the tangent of 45 degrees is 1.

An automated check can be performed from the project root:

```bash
Rscript -e 'source("code/TreeHeight.R"); stopifnot(isTRUE(all.equal(TreeHeight(45, 8), 8)))'
```

Compare the first output record against an independent calculation:

```r
input <- read.csv("data/trees.csv")
output <- read.csv("results/TreeHts.csv")

expected <- input$Distance.m[1] *
    tan(input$Angle.degrees[1] * pi / 180)

print(expected)
print(output$height_m[1])

stopifnot(isTRUE(all.equal(
    expected,
    output$height_m[1]
)))
```

#### Revisions following formative feedback

- Removed personal absolute file paths.
- Implemented project-relative input and output paths.
- Corrected the function argument order to accept angle followed by distance.
- Separated the height calculation from file processing.
- Added validation of the expected input columns.
- Added checks for missing, non-numeric and non-finite measurements.
- Added validation of distance and angle ranges.
- Preserved the original observations and column order.
- Ensured that the output directory is created automatically.

---

### 6.2 Generalised Tree Height Calculation

**Script:** `code/get_TreeHeight.R`

#### Objective

Extend the tree height calculation into a reusable command-line program that accepts a user-specified CSV input file.

#### Running the script

```bash
Rscript code/get_TreeHeight.R data/trees.csv
```

#### Input file

```text
data/trees.csv
```

Other CSV files may be supplied provided that they follow the required column structure and measurement constraints.

#### Output file

```text
results/trees_treeheights.csv
```

The output filename is generated from the basename of the supplied input file.

Inputs with identical basenames in different directories will produce the same output filename. This should be considered when processing multiple datasets.

#### Error handling

The script checks:

- The number of command-line arguments.
- Whether the input file exists.
- Whether the input file is readable.
- Whether the required columns are present.
- Whether measurements are numeric and finite.
- Whether distance and angle measurements fall within valid ranges.

#### Verification

Compare the output of the fixed and generalised tree height scripts:

```bash
Rscript code/TreeHeight.R
Rscript code/get_TreeHeight.R data/trees.csv

diff results/TreeHts.csv results/trees_treeheights.csv
```

Identical output files should produce no differences.

Test missing arguments:

```bash
Rscript code/get_TreeHeight.R
```

Test excess arguments:

```bash
Rscript code/get_TreeHeight.R data/trees.csv data/trees.csv
```

Test a nonexistent input:

```bash
Rscript code/get_TreeHeight.R data/nonexistent.csv
```

To test invalid measurements without modifying the original dataset:

```bash
mkdir -p sandbox
```

```bash
Rscript -e '
trees <- read.csv("data/trees.csv")

bad_distance <- trees
bad_distance$Distance.m[1] <- -5
write.csv(
    bad_distance,
    "sandbox/invalid_distance.csv",
    row.names = FALSE
)

bad_angle <- trees
bad_angle$Angle.degrees[1] <- 90
write.csv(
    bad_angle,
    "sandbox/invalid_angle.csv",
    row.names = FALSE
)
'
```

Run the invalid-input tests:

```bash
Rscript code/get_TreeHeight.R sandbox/invalid_distance.csv

Rscript code/get_TreeHeight.R sandbox/invalid_angle.csv
```

The script should report the invalid measurement and terminate without generating a new output file.

Confirm that no output was created:

```bash
test ! -e results/invalid_distance_treeheights.csv &&
    echo "PASS: invalid distance produced no output"

test ! -e results/invalid_angle_treeheights.csv &&
    echo "PASS: invalid angle produced no output"
```

#### Revisions following formative feedback

- Corrected inconsistent object and variable names.
- Corrected spelling errors in function calls and column references.
- Improved command-line argument validation.
- Added informative input validation errors.
- Removed active debugging breakpoints from the final executable workflow.
- Improved output filename generation.
- Ensured that the original input file is not overwritten.
- Improved comments and code organisation.

---

### 6.3 Shell Wrapper for Tree Height Calculation

**Script:** `code/run_get_TreeHeight.sh`

#### Objective

Demonstrate how Bash can be used to execute an R analysis as part of a reproducible computational workflow.

#### Running the script

```bash
bash code/run_get_TreeHeight.sh
```

#### Input

```text
data/trees.csv
```

#### Output

```text
results/trees_treeheights.csv
```

The wrapper executes the generalised R script using the supplied tree dataset.

#### Revisions following formative feedback

- Corrected the shell interpreter declaration.
- Improved project-relative path handling.
- Ensured that execution stops if the R script fails.
- Removed unnecessary commands.

#### Verification

Compare the output generated by the wrapper with the output generated by running the R script directly.

```bash
diff results/TreeHts.csv results/trees_treeheights.csv
```

---

### 6.4 Pound Hill Plant Community Analysis

**Script:** `code/pound_hill_analysis.R`

#### Objective

Prepare, validate, summarise and visualise ecological plant community data collected from the Pound Hill cultivation experiment.

The analysis examines differences in plant species richness and abundance among cultivation treatments.

#### Input files

```text
data/pound_hill_data.csv
data/pound_hill_meta_data.csv
```

#### Running the analysis

```bash
Rscript code/pound_hill_analysis.R
```

#### Data preparation

The analysis involves:

1. Importing and inspecting the raw data and metadata.
2. Transposing the original dataset into an appropriate tabular structure.
3. Identifying cultivation, block, plot and quadrat identifiers.
4. Restructuring species observations into long format.
5. Validating species counts.
6. Handling blank species counts according to the interpretation specified for this dataset.
7. Calculating quadrat-level richness and abundance.
8. Aggregating quadrat measurements into plot-level summaries.
9. Visualising differences among cultivation treatments.

Blank species counts are interpreted as zero for this particular dataset. This assumption is dataset-specific and should not be applied automatically to other ecological datasets.

#### Species richness

Species richness is calculated as the number of species with an abundance greater than zero within a quadrat.

```r
sum(Count > 0)
```

Mean species richness is then calculated across the quadrats belonging to each plot.

#### Species abundance

Total abundance is calculated as the sum of species counts within each quadrat.

```r
sum(Count)
```

Mean abundance is calculated across quadrats within each plot.

Richness and abundance represent different ecological properties. Richness describes the number of species present, whereas abundance describes the total number of individuals recorded.

#### Output files

```text
results/pound_hill_plot_richness.csv
results/pound_hill_plot_richness.pdf
results/pound_hill_plot_abundance.csv
results/pound_hill_plot_abundance.pdf
results/pound_hill_treatment_summary.csv
```

| Output | Description |
|---|---|
| `pound_hill_plot_richness.csv` | Mean species richness for each plot. |
| `pound_hill_plot_richness.pdf` | Plot-level richness visualisation by cultivation treatment. |
| `pound_hill_plot_abundance.csv` | Mean species abundance for each plot. |
| `pound_hill_plot_abundance.pdf` | Plot-level abundance visualisation by cultivation treatment. |
| `pound_hill_treatment_summary.csv` | Descriptive statistics for richness and abundance by treatment. |

#### Results and ecological interpretation

The dataset contains 12 plots distributed across three cultivation treatments, with four plots per treatment.

The following descriptive statistics were obtained during development:

| Cultivation treatment | Number of plots | Median plot richness | SD of plot richness | Median plot abundance | SD of plot abundance |
|---|---:|---:|---:|---:|---:|
| March | 4 | 7.45 | 1.77 | 133.58 | 73.94 |
| May | 4 | 9.80 | 1.84 | 143.47 | 26.79 |
| October | 4 | 6.90 | 1.78 | 178.00 | 70.27 |

The May cultivation treatment had the highest median plot-level species richness, followed by March and October. Within-treatment variation in richness was relatively similar across the three treatments.

In contrast, the October cultivation treatment had the highest median plot-level abundance. Abundance was more variable among plots in the March and October treatments than in the May treatment.

These patterns demonstrate that higher abundance does not necessarily correspond to higher species richness.

The comparisons are descriptive and do not independently establish a statistically significant or causal effect of cultivation timing. Formal inference would require an appropriate statistical analysis accounting for the experimental design.

#### Verification

Inspect the generated CSV files:

```bash
head results/pound_hill_plot_richness.csv

head results/pound_hill_plot_abundance.csv

cat results/pound_hill_treatment_summary.csv
```

Check the number of plot-level observations:

```bash
wc -l results/pound_hill_plot_richness.csv

wc -l results/pound_hill_plot_abundance.csv
```

Both plot-level datasets should contain 12 data rows and one header row.

Check the number of plots per cultivation treatment:

```bash
Rscript -e '
d <- read.csv("results/pound_hill_plot_richness.csv")
stopifnot(nrow(d) == 12)
print(table(d$Cultivation))
stopifnot(all(table(d$Cultivation) == 4))
'
```

The analysis includes checks comparing plot-level means against the corresponding quadrat-level measurements.

Inspect the generated figures to confirm that:

- All 12 plots are represented.
- Cultivation treatments are correctly labelled.
- Axis labels accurately describe the response variables.
- Richness and abundance are presented separately.
- The plotted values agree with the generated summaries.

On macOS, the figures can be opened using:

```bash
open results/pound_hill_plot_richness.pdf

open results/pound_hill_plot_abundance.pdf
```

#### Revisions following formative feedback

- Improved separation of data preparation, validation, summarisation and visualisation.
- Added checks for the required sampling identifiers.
- Improved validation of species abundance measurements.
- Clarified the dataset-specific interpretation of blank species counts.
- Distinguished species richness from total abundance.
- Used quadrat-level calculations before aggregation to the plot level.
- Added checks for the expected number of plots.
- Included independent arithmetic checks of plot-level means.
- Improved figure labels and treatment ordering.
- Added ecological interpretation of the observed patterns.
- Ensured that all generated files are written to `results/`.

---

## 7. In-Class Practice Scripts

The repository also contains the required in-class exercises from the UNIX, Bash, Python and R teaching sessions.

These scripts demonstrate introductory programming concepts and complement the assessed practicals.

All commands below are intended to be executed from the project root. For scripts requiring arguments, use the supplied input files or temporary test files appropriate to the script's documented interface.

### 7.1 UNIX and Bash

| Script | Execution or checking instruction | Purpose and expected behaviour |
|---|---|---|
| `variables.sh` | `bash code/variables.sh` | Demonstrates shell variables, assignment and expansion. |
| `MyExampleScript.sh` | `bash code/MyExampleScript.sh` | Demonstrates basic shell commands and script execution. |
| `boilerplate.sh` | `bash code/boilerplate.sh` | Demonstrates basic Bash script structure. |
| `CheckLabel.sh` | `bash code/CheckLabel.sh` with its documented arguments | Demonstrates conditional checks and label handling. |
| `CountLines.sh` | `bash code/CountLines.sh data/tab-example.tsv` | Counts lines in an input file. Compare against `wc -l`. |
| `ConcatenateTwoFiles.sh` | Supply two input files and an output path under `results/`. | Concatenates files. Check that the output contains both inputs in order. |
| `tiff2_png.sh` | Supply a TIFF image or directory according to the script's interface. | Converts TIFF images into PNG format. Inspect the generated images. |

The shell scripts can be checked for syntax errors using:

```bash
for script in code/*.sh
do
    bash -n "$script" || break
done
```

For file-processing scripts, verify that valid inputs produce the expected outputs and that missing or invalid inputs are handled appropriately.

### 7.2 Python

| Script | Execution or checking instruction | Purpose and expected behaviour |
|---|---|---|
| `loops.py` | `python3 code/loops.py` | Demonstrates iteration using for and while loops. |
| `cfexercises1.py` | `python3 code/cfexercises1.py` | Demonstrates mathematical functions, conditionals and iteration. |
| `cfexercises2.py` | `python3 code/cfexercises2.py` | Demonstrates combined loops and conditional statements. |
| `MyExampleScript.py` | `python3 code/MyExampleScript.py` | Demonstrates basic Python script execution. |
| `boilerplate.py` | `python3 code/boilerplate.py` | Demonstrates Python program and function structure. |
| `using_name.py` | `python3 code/using_name.py` | Demonstrates the use of `__name__` and module execution. |
| `sysargv.py` | `python3 code/sysargv.py var1 var2` | Demonstrates command-line argument handling. |
| `control_flow.py` | `python3 code/control_flow.py` | Demonstrates conditional functions and prime-number calculations. |
| `test_control_flow.py` | `python3 code/test_control_flow.py` | Tests the behaviour of control flow functions. |
| `observations_practice.py` | `python3 code/observations_practice.py` | Demonstrates ecological observation validation and summarisation. |
| `test_observations_practice.py` | `python3 code/test_observations_practice.py` | Tests ordinary, boundary and invalid ecological observations. |
| `debugme.py` | `python3 code/debugme.py` | Demonstrates identifying and resolving programming errors. |

The ecological observations exercises use the supplied datasets:

```text
data/bootcamp_observations.csv
data/bootcamp_observations_boundary.csv
data/bootcamp_observations_invalid.csv
```

The automated tests should complete successfully. Where invalid observations are deliberately tested, the expected validation errors should be distinguished from unintended program failures.

Check Python syntax across the repository:

```bash
python3 -m compileall -q code/
```

Generated Python bytecode and cache directories are excluded from version control.

### 7.3 R

| Script | Execution or checking instruction | Purpose and expected behaviour |
|---|---|---|
| `basic_io.R` | `Rscript code/basic_io.R` | Demonstrates reading and writing data files. Inspect generated outputs. |
| `boilerplate.R` | `Rscript code/boilerplate.R` | Demonstrates function definition, argument classes and return values. |
| `control_flow.R` | `Rscript code/control_flow.R` | Demonstrates conditional statements and loops. |
| `r_conditionals.R` | `Rscript code/r_conditionals.R` | Demonstrates even-number, power-of-two and prime-number functions. |
| `break.R` | `Rscript code/break.R` | Demonstrates terminating a loop when a condition is met. |
| `next.R` | `Rscript code/next.R` | Demonstrates skipping selected loop iterations. |
| `try.R` | `Rscript code/try.R` | Demonstrates capturing errors without terminating repeated sampling. |
| `browse.R` | Start an interactive R session and source the script. | Demonstrates interactive debugging and inspection of intermediate values. |
| `observations_practice.R` | `Rscript code/observations_practice.R` | Demonstrates ecological observation validation, summarisation and visualisation. |
| `data_wrang.R` | `Rscript code/data_wrang.R` | Demonstrates data manipulation using base R. |
| `data_wrang_tidy.R` | `Rscript code/data_wrang_tidy.R` | Demonstrates data manipulation using tidyverse tools. |

The R file-handling and data-wrangling exercises use the supplied datasets in `data/`, including the tree, ecological observation and ecological archive datasets.

Scripts producing files should write them to `results/`. Scripts demonstrating basic programming concepts generally produce console output without requiring permanent files.

Check the syntax of all R scripts without executing them:

```bash
Rscript -e '
for (file in list.files(
    "code",
    pattern = "\\.[Rr]$",
    full.names = TRUE
)) {
    parse(file)
    cat("Syntax checked:", file, "\n")
}
'
```

#### Interactive debugging

The `browse.R` exercise should be run interactively rather than as part of an unattended batch of scripts.

Start R from the project root:

```bash
R
```

Load the script:

```r
source("code/browse.R")
```

If the script defines a function containing `browser()`, call that function using the example arguments provided in the script.

At the debugging prompt, inspect the available objects and intermediate values.

Useful debugging commands include:

| Command | Purpose |
|---|---|
| `ls()` | List objects available in the current environment. |
| `n` | Execute the next statement. |
| `c` | Continue execution. |
| `Q` | Exit the debugger. |

The debugging exercise is intended to demonstrate inspection of intermediate calculations and identification of programming errors.

#### Intentional errors in teaching examples

Some scripts deliberately demonstrate errors and debugging techniques.

For example, `try.R` captures unsuccessful sampling iterations using `try()` and allows subsequent iterations to continue.

These intentional errors are part of the teaching exercise and should not be confused with unexplained execution failures.

---

## 8. Testing and Quality Assurance

The portfolio uses several complementary approaches to testing and verification.

### 8.1 Normal cases

Normal-case testing verifies that programs produce the expected results when supplied with valid inputs.

Examples include:

- Converting the supplied TSV and CSV datasets.
- Processing valid Silwood tree survey observations.
- Calculating tree heights from valid distance and angle measurements.
- Producing plot-level richness and abundance summaries.
- Executing introductory Bash, Python and R exercises.

### 8.2 Boundary cases

Boundary testing examines behaviour at the limits of valid input ranges.

Examples include:

- Zero and negative values in conditional functions.
- Identifying 2 as a prime number.
- Minimum and maximum permitted tree measurements.
- Ecological observations containing zero counts.
- Ecological observations containing missing counts.
- FASTA files without terminal newline characters.

### 8.3 Invalid cases

Invalid-input testing checks whether programs reject inappropriate inputs with informative errors.

Examples include:

- Missing command-line arguments.
- Nonexistent input files.
- Incorrect CSV headers.
- Invalid or duplicate record identifiers.
- Unrecognised survey locations and taxa.
- Missing or non-finite measurements.
- Negative distances.
- Angles outside the permitted range.

Invalid-input tests use temporary files or supplied reusable test datasets rather than modifying the original input data.

### 8.4 Automated tests

The following commands execute the Python test scripts:

```bash
python3 code/test_control_flow.py

python3 code/test_observations_practice.py

python3 code/test_silwood_trees.py
```

Additional checks are implemented using R's `stopifnot()` function and independent numerical calculations.

### 8.5 Reproducibility of generated outputs

Scripts that create output files should be rerun using the same input datasets to confirm that their results are reproducible.

For example:

```bash
bash code/tabtocsv.sh data/tab-example.tsv

mkdir -p sandbox

cp results/tab-example.tsv.csv sandbox/tab-example-first.csv

bash code/tabtocsv.sh data/tab-example.tsv

cmp sandbox/tab-example-first.csv results/tab-example.tsv.csv
```

No output from `cmp` indicates that the two files are identical.

For ecological analyses, reproducibility can be assessed by comparing generated CSV files, numerical summaries and figure contents across repeated runs.

PDF files may contain different creation metadata between runs, so byte-for-byte equality is not necessarily required for identical plotted results.

Random simulations use fixed seeds where appropriate to improve reproducibility.

### 8.6 Testing evidence

The following table records available development evidence and the expected checks for the final portfolio.

| Component | Evidence or verification target |
|---|---|
| FASTA analysis | Correct input datasets, header exclusion, sequence reconstruction, motif counts and nucleotide ratio. |
| Shell converters | Correct delimiter replacement, preservation of records and handling of invalid arguments. |
| Silwood tree validation | Automated tests completed successfully during development. |
| Oak species summary | Expected counts of four accepted observations for each oak species. |
| Tree height function | A distance of 8 m and angle of 45 degrees should produce a height of 8 m. |
| Fixed tree height analysis | Expected 120 output observations. |
| Generalised tree height analysis | Output should match the fixed tree height analysis for the same input. |
| Invalid tree measurements | Invalid measurements should produce informative errors without generating new outputs. |
| Pound Hill richness | Development results contain 12 plots, with the highest median richness in the May treatment. |
| Pound Hill abundance | Development results show the highest median abundance in the October treatment. |
| Practice scripts | Check execution, expected console behaviour and generated files where applicable. |
| Fresh-clone verification | Complete using the instructions in Section 11 and record the outcome before submission. |

---

## 9. Summary of Revisions Following Formative Feedback

| Area | Revisions |
|---|---|
| UNIX sequence analysis | Corrected input datasets, sequence reconstruction, motif counting and nucleotide-ratio calculation. |
| Shell scripting | Improved argument validation, quoting, file handling and conversion error reporting. |
| Python programming | Improved modularity, validation rules, standardisation and reporting of invalid observations. |
| Python testing | Added and expanded automated tests covering normal, boundary and invalid cases. |
| R programming | Corrected function interfaces, object names, input paths and measurement validation. |
| Tree height analysis | Improved reusable calculations, generalised input handling and independent verification. |
| Pound Hill analysis | Improved data preparation, quadrat and plot aggregation, validation, visualisation and ecological interpretation. |
| Practice scripts | Completed the required introductory Bash, Python and R exercises. |
| Repository organisation | Separated source code, supplied datasets, generated results and disposable test files. |
| Version control | Excluded generated results, Python caches, R session files and local scratch work. |
| Documentation | Expanded execution instructions, software requirements, input/output descriptions and verification procedures. |

These revisions aim to improve the correctness, transparency, maintainability and reproducibility of the coursework portfolio.

---

## 10. Repository Organisation and Version Control

Git is used to track source code, supplied datasets, reusable test inputs and project documentation.

Generated results are excluded because they can be reproduced by executing the corresponding scripts.

The `.gitignore` file excludes:

```gitignore
# macOS
.DS_Store

# R
.RData
.Rhistory
Rplots.pdf

# Python
__pycache__/
*.pyc

# Temporary files
*.tmp

# Generated results
/results/*
!/results/.gitkeep

# Scratch work
/sandbox/
```

The supplied datasets are retained under `data/` to ensure that the portfolio can be executed independently of the original working environment.

Programs use project-relative paths rather than personal absolute paths.

Temporary files generated during testing are stored in ignored directories and are not included in the final submitted repository.

Check the repository status using:

```bash
git status --short
```

Check that generated results and scratch files are excluded:

```bash
git ls-files results/ sandbox/
```

The expected tracked file is:

```text
results/.gitkeep
```

Check for accidentally tracked Python cache files:

```bash
git ls-files | grep -E '(__pycache__/|\.pyc$)'
```

No output is expected.

Descriptive Git commit messages are used to document changes made during development and revisions following formative feedback.

---

## 11. Reproducing the Portfolio from a Fresh Clone

The portfolio is organised so that another user can clone the repository, install the required dependencies and execute the practicals without relying on personal file paths or previously generated results.

### Step 1: Clone the repository

Clone the GitHub repository into a new directory:

```bash
git clone <repository-url> CMEECourseWork-final-test

cd CMEECourseWork-final-test
```

Replace `<repository-url>` with the URL of the submitted GitHub repository.

### Step 2: Check dependencies

```bash
python3 --version

Rscript --version

bash --version

git --version
```

Install the required R packages and image-conversion software if necessary.

### Step 3: Check the repository structure

```bash
ls -1 code/

ls -1 data/

git ls-files results/
```

The fresh clone should contain all required source scripts and input datasets, without generated result files.

### Step 4: Run Assignment 1

Inspect and execute the numbered UNIX commands:

```bash
cat code/unixPrac1.txt

cd code
```

Run the five numbered commands individually, then return to the project root:

```bash
cd ..
```

Run the file converters:

```bash
bash code/tabtocsv.sh data/tab-example.tsv
```

```bash
for file in data/temperatures/180{0..3}.csv
do
    bash code/csvtospace.sh "$file"
done
```

### Step 5: Run Assignment 2

```bash
python3 code/test_silwood_trees.py

python3 code/clean_silwood_trees.py
```

Inspect the cleaned dataset, validation issues and oak species summary.

### Step 6: Run Assignment 3

```bash
Rscript code/TreeHeight.R

Rscript code/get_TreeHeight.R data/trees.csv

bash code/run_get_TreeHeight.sh

Rscript code/pound_hill_analysis.R
```

Compare the tree height outputs:

```bash
diff results/TreeHts.csv results/trees_treeheights.csv
```

Inspect the Pound Hill summaries and figures.

### Step 7: Run the in-class practice scripts

Follow the execution and checking instructions in Section 7.

Run the automated Python tests:

```bash
python3 code/test_control_flow.py

python3 code/test_observations_practice.py
```

Run the interactive debugging exercise separately.

### Step 8: Check normal, boundary and invalid cases

Follow the verification procedures in Sections 4–8.

Confirm that:

- Valid inputs produce the expected results.
- Boundary cases are handled correctly.
- Invalid inputs produce informative errors.
- Generated output files are stored in the appropriate directory.
- Repeated execution produces consistent numerical results.

### Step 9: Check repository cleanliness

```bash
git status --short
```

Running the portfolio should not modify tracked input datasets or introduce untracked generated results.

### Step 10: Confirm the submitted commit

```bash
git log -1 --oneline

git rev-parse HEAD
```

Compare the commit identifier with the latest commit displayed on GitHub.

Any corrections identified during fresh-clone testing should be made in the original coursework repository, committed and pushed to GitHub. The updated version should then be checked again.

---

## 12. Use of Artificial Intelligence

Generative artificial intelligence (ChatGPT) was used as a supplementary learning tool throughout the coursework, primarily to support debugging and improve understanding of programming concepts.

AI assistance was used to:

- Understand the functionality and logic of UNIX, Bash, Python and R code.
- Interpret error messages and identify potential causes of programming errors.
- Explore debugging strategies and understand suggested code corrections.
- Improve understanding of functions, loops, conditional statements and data-processing methods.
- Understand testing procedures and the behaviour of code under normal, boundary and invalid input conditions.

AI assistance was used alongside the coursebook, practical instructions and formative feedback to support learning and improve programming skills.

The author takes responsibility for understanding, reviewing, testing and verifying the submitted code and its outputs.

---

## 13. References and Learning Resources

The primary teaching resource for this portfolio is the MulQuaBio coursebook.

- MulQuaBio coursebook: https://mulquabio.github.io/MQB/
- UNIX: https://mulquabio.github.io/MQB/notebooks/unix.html
- Shell scripting: https://mulquabio.github.io/MQB/notebooks/shell-scripting.html
- Python: https://mulquabio.github.io/MQB/notebooks/python.html
- R: https://mulquabio.github.io/MQB/notebooks/r.html
- Python documentation: https://docs.python.org/3/
- R documentation: https://www.r-project.org/
- Git documentation: https://git-scm.com/doc
- ImageMagick documentation: https://imagemagick.org/

The biological and ecological datasets used in the assessed practicals were supplied through the CMEE Bootcamp teaching materials.

---

## 14. Author

**Hiu Yan Lau (Ally)**

MRes Ecology, Evolution and Conservation  
Imperial College London

CMEE Bootcamp Coursework Portfolio  
Academic Year 2026–2027
