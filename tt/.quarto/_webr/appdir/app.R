library(shiny)
library(bslib)
library(ggplot2)
library(palmerpenguins)

ui <- page_fluid(
  sliderInput(
    "slider",
    label = "Number of bins",
    min = 10,
    max = 60,
    value = 20
  ),
  plotOutput("plot"), 
  tableOutput("table") 
)

server <- function(input, output) {
  # tt <- tidytuesdayR::tt_load(2026, week = 51)
  # df <- tt$treasure
  df <- read.csv("data/2026_51_treasure.csv")
  output$table <- renderTable(df, striped = TRUE) 
  
  output$plot <- renderPlot( 
    { 
      ggplot(data = df, aes(x=n)) + 
        geom_histogram(bins = input$slider) 
    } 
  ) 
}

shinyApp(ui = ui, server = server)

