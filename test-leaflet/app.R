#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(glue)
library(leaflet)
library(sf)

# Define UI for application that draws a histogram
ui <- fluidPage(

    # Application title
    titlePanel("Testing leaflet mapping"),

    # Sidebar with a slider input for number of bins 
    sidebarLayout(
        sidebarPanel(
          checkboxInput("map_shower", "Show map?")
        ),

        # Show a plot of the generated distribution
        mainPanel(
           leafletOutput("mappo")
        )
    )
)

# Define server logic required to draw a histogram
server <- function(input, output, session) {

  dioceses <- read_sf(here("all-dioceses-simplified.geojson"))
  
  dioceses <- mutate(dioceses,
                     numeric = runif(n(), min = 1, max = 4),
                     bool = as.logical(round(runif(n()))))
  
output$mappo <- renderLeaflet(
  leaflet(dioceses) |>
    addTiles()
)

observe({
  if(input$map_shower){
    leafletProxy("mappo", session) |>
      addPolygons(data = dioceses, group = "foo")
  } else {
    leafletProxy("mappo", session) |>
      clearGroup("foo")
  } 
})

}

# Run the application 
shinyApp(ui = ui, server = server)
