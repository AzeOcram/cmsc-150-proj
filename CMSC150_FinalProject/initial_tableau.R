# Script for generating initial tableau

source("data.R")
options(max.print = 100000)

buildTableau <- function(chosenProjects) {
  numProjects <- length(chosenProjects)
  projectIndex <- match(chosenProjects, projectNames)
  
  #1. Construct Primal Matrix (BEFORE transposing)
  #rows: pollutant + storage per project + objective
  rows <- numConstraints + numProjects + 1
  
  #cols: projects + RHS (NO slack variables yet, NO Z column yet)
  cols <- numProjects + 1
  
  primalMat <- matrix(data = 0, nrow = rows, ncol = cols)
  
  #2. Start filling in the matrix
  
  # Fill pollutant constraint rows (rows 1-10)
  for (i in 1:numConstraints) {
    #pollutant coefficients
    primalMat[i, 1:numProjects] <- pollutants[projectIndex, i]
    
    #RHS: pollutant target
    primalMat[i, cols] <- targets[i]
  }
  
  # Fill storage/upper bound constraint rows (rows 11-40)
  for (j in 1:numProjects) {
    rowIndex <- numConstraints + j  # Start after pollutant rows
    
    # Coefficient for project j (identity matrix: 1 in column j)
    primalMat[rowIndex, j] <- -1
    
    #RHS: upper bound (20)
    primalMat[rowIndex, cols] <- -upper_bounds  # = -20
  }
  
  # Project Costs at the final row
  primalMat[rows, 1:numProjects] <- projectCosts[projectIndex]
  
  #3. Initialize the final initial tableau
  dualRows <- cols
  dualCols <- rows + numProjects + 1
  
  initialTableau <- matrix(data = 0, nrow = dualRows, ncol = dualCols)
  primalMat <- t(primalMat)
  
  #4. Fill the transposed tableau
  initialTableau[, 1:(ncol(primalMat)-1)] <- primalMat[, -ncol(primalMat)] #exclude RHS
  initialTableau[dualRows, ] <- initialTableau[dualRows, ] * -1 #objective row (negated)
  
  #5. Adding Slack Variables
  for (j in 1:(numProjects+1)) {
    slackColIndex <- (rows - 1) + j 
    initialTableau[j, slackColIndex] <- 1  
  }
  
  #6. Lastly add the Solution Column
  initialTableau[, dualCols] <- primalMat[,rows]
  
  #7. Column Names
  sCol <- paste0("S", 1:numConstraints)
  xCol <- paste0("X", 1:numProjects)
  slackCol <- paste0("s", 1:numProjects)
  zCol <- "Z"
  solCol <- "Sol"
  
  # Combine all column names
  colnames(initialTableau) <- c(sCol, xCol, slackCol, zCol, solCol)
  print(initialTableau)
  #8. Return a labeled list
  return(list(
    tableau = initialTableau,
    chosenProjects = chosenProjects,
    slackStartCol = numConstraints + numProjects + 1
  ))
}
