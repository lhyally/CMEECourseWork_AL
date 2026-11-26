#!/bin/bash

NumLines=`wc -l < "$1"`
echo "The file $1 has $NumLines lines"
echo

# The backticks "`" are valid command-substitution syntax
# Compare with the easier-to-nest NumLines=$(wc -l < "$1"), neither form changes what wc counts 
# < connects the named file to standard input 
# wc -l "$1" then prints just the newline count, rather than a count followed by the input filename, as wc -l "$1" would
# Recall that an unterminated final line is not counted by wc -l. 