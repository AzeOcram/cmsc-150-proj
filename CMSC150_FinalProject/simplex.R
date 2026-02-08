# Marc Gerard R. Odon, 2024-06718
# CMSC 150 - Exercise 06
# Simplex

#main function
Simplex <- function(initialTableau, displayIterations, appendIteration, isMax){
  tableau <- initialTableau$tableau
  chosenProjects <- length(initialTableau$chosenProjects)
  slackStartCol <- initialTableau$slackStartCol
  row <- nrow(tableau)
  col <- ncol(tableau)
  
  #1 Log initial tableau (Iteration 0)
  if(displayIterations && !is.null(appendIteration)){
    appendIteration(tableau, getPrimalSolution(tableau, row, col, slackStartCol, chosenProjects))
  }
  
  #2 Loop until there is no negative in the last row (i used the any function here)
  while(any(tableau[row, 1:(col-1)] < 0)){  # Fix: exclude RHS from check
    
    #3 store the column where the highest negative occurs
    PIVOT_COLUMN <- which.min(tableau[row, 1:(col-1)])
    
    #4 get test ratios to find pivot row
    TEST_RATIOS <- getTestRatios(tableau, TEST_RATIOS, row, col, PIVOT_COLUMN)
    
    # Check for unbounded solution
    if(all(TEST_RATIOS == Inf)){
      warning("Infeasible!")
      return(list(status = "infeasible", finalTableau = tableau,
                  basicSolution = NULL, z=0))
    }
    
    #5 get pivot row and pivot element
    PIVOT_ROW <- which.min(TEST_RATIOS)
    PIVOT_ELEMENT <- tableau[PIVOT_ROW, PIVOT_COLUMN]
    
    #6 substitute normalized pivot row
    tableau[PIVOT_ROW,] <- tableau[PIVOT_ROW,]/PIVOT_ELEMENT
    
    #7 Do forward elimination
    tableau <- ForwardElimination(tableau, row, PIVOT_ROW, PIVOT_COLUMN)
    
    # Log after completing the pivot operation
    if(displayIterations && !is.null(appendIteration)){
      appendIteration(tableau, getPrimalSolution(tableau, row, col, slackStartCol, chosenProjects))
    }
  }
  
  #8 Store and return final answer
  if(!isMax){
    # Get primal solution from last row of dual tableau
    finalAnswer <- list(
      status = "feasible",
      finalTableau = tableau,
      basicSolution = getPrimalSolution(tableau, row, col, slackStartCol, chosenProjects),
      z = tableau[row, col]
    )
  } else {
    finalAnswer <- list(
      status = "feasible",
      finalTableau = tableau,
      basicSolution = getSol(tableau, row, col),
      z = tableau[row, col]
    )
  }
  
  return(finalAnswer)
}

#a helper function for the forward elimination process
ForwardElimination <- function(tableau, row, PIVOT_ROW, PIVOT_COLUMN){
  for(i in 1:row){
    if (i == PIVOT_ROW) next
    tableau[i,] <- tableau[i,] - (tableau[PIVOT_ROW,] * tableau[i, PIVOT_COLUMN])
  }
  return(tableau)
}

#a helper function for listing the solution table
getSol <- function(tableau, row, col){
  solution <- c()
  
  for(j in 1:(col-1)){ #loop thru all columns except last
    #find the col indices where j == 1
    ones <- which(tableau[,j] == 1)
    
    if(length(ones) == 1){ #if there is only one append solution, else 0
      solution <- c(solution, tableau[ones, col])
    } else{
      solution <- c(solution, 0)
    }
  }
  #return in matrix form
  solMatrix <- matrix(data = solution, nrow = 1, ncol = col-1, byrow = TRUE)
  return(solMatrix)
}

#a helper function for getting the test ratios
getTestRatios <- function(tableau, TEST_RATIOS, row, col, PIVOT_COLUMN){
  TEST_RATIOS <- c()
  for(i in 1:(row-1)){
    #add a division by zero checker
    denominator <- tableau[i, PIVOT_COLUMN]
    if (denominator > 0){
      TEST_RATIOS <- c(TEST_RATIOS, tableau[i, col] / denominator)
    } else{
      TEST_RATIOS <- c(TEST_RATIOS, Inf) # i used positive infinity as filler to denote that its not the lowest
    }
  }
  TEST_RATIOS <- c(TEST_RATIOS, Inf)  # Add Inf for last row
  return(TEST_RATIOS)
}

getPrimalSolution <- function(tableau, row, col, slackStartCol, chosenProjects){
  
  # Extract the primal variable columns
  primalVals <- tableau[row, slackStartCol:(slackStartCol + chosenProjects - 1)]
  
  solMatrix <- matrix(
    data = primalVals,
    nrow = 1,
    ncol = chosenProjects,
    byrow = TRUE
  )
  
  # Set proper X variable names (X1, X2, X3, ...)
  colnames(solMatrix) <- paste0("X", 1:chosenProjects)
  
  return(solMatrix)
}
