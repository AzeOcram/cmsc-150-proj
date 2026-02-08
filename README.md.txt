!--THIS README.md file is for the developer's use--!

# Greenvale Pollution Mitigation Program

## Description
A Shiny web application that uses the Simplex algorithm to optimize pollution mitigation project selection.

## Files
- `gui.R` - Shiny UI and server
- `main.R` - Core computation logic (connects backend to frontend)
- `initial_tableau.R` - Initial Tableau generation
- `simplex.R` - Simplex algorithm implementation
- `data.R` - Project data
- `css.R` - Styling
- `CMSC150_FinalProject.Rproject` - File settings

## Needed packages
- library(shiny)
- library(shinyWidgets)
- library(base64enc)

## How to Run
1. In RStudio open the `CMSC150_FinalProject.Rproject`
2. Go to `gui.R` and Run App ((Ctrl+A) + Enter)
3. Read Greenvale User Manual for How to Use

##Specifications
1. Simplex Method works for Maximization and Minimization (isMax)
2. `initial_tableau.R` is tailored for this project only

## Author
Marc Gerard R. Odon (2024-06718)  
CMSC 150 - Numerical and Symbolic Computation  
Academic Year: 2025-2026, First Semester, University of the Philippines Los Baños

Date Submitted: November 24, 2025