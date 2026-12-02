filter_cars <- function(data, cyl, hp_range) {
  data <- data[data$hp >= hp_range[1] & data$hp <= hp_range[2], ]
  if (!identical(as.character(cyl), "All")) {
    data <- data[data$cyl == as.numeric(cyl), ]
  }
  data
}

server <- function(input, output, session) {
  filtered <- reactive(filter_cars(mtcars, input$cyl, input$hp))

  output$n_cars <- renderText(nrow(filtered()))
  output$avg_mpg <- renderText(round(mean(filtered()$mpg), 1))
  output$avg_hp <- renderText(round(mean(filtered()$hp), 1))

  output$scatter <- renderPlot({
    d <- filtered()
    validate(need(nrow(d) > 0, "No cars match the filters"))
    plot(d[[input$x]], d$mpg, xlab = input$x, ylab = "mpg", pch = 19, col = "steelblue")
  })

  output$table <- renderTable(head(filtered(), 10), rownames = TRUE)
}
