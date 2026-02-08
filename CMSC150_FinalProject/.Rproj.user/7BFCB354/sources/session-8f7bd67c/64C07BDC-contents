library(shiny)
library(shinyWidgets)
source("main.R")    # compute() and Simplex
source("data.R")    # projectNames, projectCosts
source("css.R")     # app_css

imgPaths <- list(
  leaf_icon = "images/leaf-icon.png",
  logo2    = "images/logo-2.png",
  det1     = "images/det1.png",
  det2     = "images/det2.png",
  det3     = "images/det3.png",
  det4     = "images/det4.png",
  det5     = "images/det5.png",
  det6     = "images/det6.png"
)

images <- loadImages(imgPaths)

ui <- fluidPage(
  # Google Fonts & CSS
  tags$link(rel = "stylesheet", href = "https://fonts.googleapis.com/css2?family=League+Spartan:wght@400;700&display=swap"),
  tags$style(HTML(app_css)),
  
  # Top bar
  div(class = "top-bar"),
  
  # Sub-bar with info button and logo
  div(class = "sub-bar",
      actionButton("info_btn", label = NULL, icon = icon("info-circle"),
                   style = "position:absolute; left:10px; top:10px; background:transparent; color:white; border:none; font-size:20px;"),
      img(src = images$leaf_icon, alt = "Logo"),
      h6("GOFORGREEN.COM")
  ),
  
  # Separator line
  div(style = "width:100%; height:2px; background-color: rgba(128,128,128,0.3);"),
  
  # Main container
  div(class = "main-container",
      
      # Text / Header section
      div(class = "text-tab",
          div(class = "middle",
              img(src = images$logo2, alt = "Logo"),
              h1("GREENVALE"),
              h5("POLLUTION MITIGATION PROGRAM")
          ),
          h6("Select the mitigation projects you want to evaluate. Each option affects different pollutants at a certain cost, 
              and your choices will show how well Greenvale can meet its reduction targets.")
      ),
      
      # Project selection section
      div(class = "project-tab",
          div(class = "project-header",
              h3("Mitigation Projects"),
              actionButton("select_all", "Select / Deselect All", class = "select-all-btn-header")
          ),
          
          # Project checkboxes
          checkboxGroupButtons(
            inputId = "chosenProjects",
            label = NULL,
            choices = projectNames,
            justified = FALSE,     
            status = "success",
            size = "lg",
            direction = "horizontal",
            checkIcon = list(yes = icon("check"))
          ),
          
          # Compute button + display iteration toggle
          div(class = "compute-container",
              actionButton("compute", "Compute", class = "compute-btn"),
              div(style = "text-align:center;",
                  checkboxInput("displayIteration", "Display each iteration", value = FALSE)
              )
          )
      )
  )
)


server <- function(input, output, session) {
  # Info button modal
  observeEvent(input$info_btn, {
    infoModal(images[c("det1", "det2", "det3", "det4", "det5", "det6")])
  })
  
  # Select / Deselect All logic
  observeEvent(input$select_all, {
    if(length(input$chosenProjects) < length(projectNames)){
      updateCheckboxGroupButtons(session, "chosenProjects", selected = projectNames)
    } else {
      updateCheckboxGroupButtons(session, "chosenProjects", selected = character(0))
    }
  })
  
  # Compute logic
  observeEvent(input$compute, {
    if(!validateSelection(input$chosenProjects)) return() #error check
    
    appendIteration <- iterationLogger()
    result <- compute(input$chosenProjects, input$displayIteration, appendIteration)
    iterationText <- appendIteration()
    
    #build df
    df <- if(result$status != "infeasible") {
      buildSolution(result, input$chosenProjects)
    } else {
      NULL
    }
    
    #show result modal
    showResult(result, df, iterationText, input$displayIteration)
    
    #show solution and iteration log
    if(result$status != "infeasible") {
      output$basicSolutionModal <- renderTable({ df }, rownames=FALSE)
      if(input$displayIteration && iterationText != "") 
        output$iterationLogModal <- renderText({ iterationText })
    } else {
      # Render iteration log for infeasible case
      if(input$displayIteration && iterationText != "") 
        output$modal_iteration_log_infeasible <- renderText({ iterationText })
    }
  })
}

infoModal <- function(image_list){ #helper function for Info Modal
  showModal(modalDialog(
    title = "About This App",
    div(
      style = "max-height: 400px; overflow-y: auto;",
      lapply(image_list, function(src) {
        img(src = src, height = "800px", style = "margin:5px;")
      })
    ),
    easyClose = TRUE,
    footer = modalButton("Close")
  ))
}

validateSelection <- function(chosenProjects){ #a helper function for validating selections
  if(length(chosenProjects) == 0){
    showNotification("Please select at least one project before computing.", type = "error")
    return(FALSE)
  }
  return(TRUE)
}

buildSolution <- function(result, chosenProjects){ # a helper function for building a dataframe for solution
  idx <- which(projectNames %in% chosenProjects)
  df <- data.frame(
    Project = chosenProjects,
    Units   = as.numeric(result$basicSolution),
    Cost    = as.numeric(result$basicSolution) * projectCosts[idx]
  )
  df[df$Units > 1e-9, ]  # Keep only non-zero solutions
}

showResult <- function(result, df, iteration_text="", display_iter=FALSE){
  # Infeasible case
  if(result$status == "infeasible"){
    showModal(modalDialog(
      title = "Computation Result",
      div(
        h1("Status: INFEASIBLE", style = "color:red;"),
        h4("The selected projects cannot meet the pollution reduction targets."),
        p("Please try selecting different or additional projects."),
        if(display_iter && iteration_text != "") {
          tagList(
            br(),
            h4("Iteration Log"),
            div(style = "max-height:300px; overflow:auto; font-family:monospace; background-color:#f9f9f9; padding:5px; border-radius:5px;",
                verbatimTextOutput("modal_iteration_log_infeasible"))
          )
        }
      ),
      easyClose = TRUE,
      size = "l",
      footer = modalButton("Close")
    ))
    return()
  }
  
  # Feasible case
  showModal(modalDialog(
    title = "Computation Result",
    div(
      h1(paste0("Status: ", toupper(result$status)), 
         style = ifelse(result$status=="infeasible", "color:red;", "color:green;")),
      if(result$status != "infeasible") h1(paste0("Total Cost = $", formatC(result$z, format = "f", digits = 2, big.mark = ","))),
      h4("Basic Solution"),
      tableOutput("basicSolutionModal"),
      if(display_iter && iteration_text != ""){
        tagList(
          br(),
          h4("Iteration Log"),
          div(style="max-height:300px; overflow:auto; font-family:monospace; background-color:#f9f9f9; padding:5px; border-radius:5px;",
              verbatimTextOutput("iterationLogModal"))
        )
      }
    ),
    easyClose = TRUE,
    size = "l",
    footer = modalButton("Close")
  ))
}

iterationLogger <- function() {
  text <- ""
  counter <- -1
  function(tableau = NULL, sol = NULL) {
    if (!is.null(tableau) && !is.null(sol)) {
      counter <<- counter + 1
      text <<- paste0(text, "\n\n--- Iteration ", counter, " ---\n",
                      "Tableau:\n", paste(capture.output(tableau), collapse="\n"),
                      "\nBasic Solution:\n", paste(capture.output(sol), collapse="\n"))
    }
    return(text)  # always return the current log
  }
}

#call app
shinyApp(ui = ui, server = server)