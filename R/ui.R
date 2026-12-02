library(shiny)

ui <- fluidPage(
  titlePanel("Demo Dashboard (mtcars)"),
  sidebarLayout(
    sidebarPanel(
      selectInput("cyl", "Cylinders", choices = c("All", sort(unique(mtcars$cyl)))),
      sliderInput("hp", "Horsepower range", min = 50, max = 350, value = c(50, 350)),
      selectInput("x", "X variable", choices = c("wt", "hp", "disp", "drat", "qsec"), selected = "wt")
    ),
    mainPanel(
      fluidRow(
        column(4, wellPanel(h5("Cars"), textOutput("n_cars"))),
        column(4, wellPanel(h5("Avg MPG"), textOutput("avg_mpg"))),
        column(4, wellPanel(h5("Avg HP"), textOutput("avg_hp")))
      ),
      plotOutput("scatter"),
      tableOutput("table")
    )
  )
)
