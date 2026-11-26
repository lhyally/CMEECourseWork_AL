#!/usr/bin/env bash

set -e

# Move to the repository root regardless of launch location.
cd "$(dirname "$0")/.."

Rscript code/get_TreeHeight.R data/trees.csv

