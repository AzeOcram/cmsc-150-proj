#The file that communicates with the GUI

source("Simplex.R")
source("initial_tableau.R")

#load images
library(base64enc)

loadImages <- function(img_paths){
  # img_paths: named list of relative paths
  lapply(img_paths, function(path){
    paste0("data:image/png;base64,", base64enc::base64encode(path))
  })
}

#Compute Function
compute <- function(chosenProjects, display_iter = FALSE, appendIteration = NULL) {

  result <- Simplex(buildTableau(chosenProjects), display_iter, appendIteration, FALSE)

  return(result)
}

