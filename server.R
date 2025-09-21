server <- function(input, output, session){
  
  # --- Filtro categorías ---
  output$categoria_ui <- renderUI({
    if (input$tipo == "Geografia") {
      return(NULL)

    } else if(input$tipo == "Sexo" ){
      selectInput('categoria', 'Sexo',
                  choices = c(sexos),
                  selected = 'Total')   
      
    } else if(input$tipo == 'Edad'){
      selectInput('categoria', 'Grupo etario',
                  choices = c(edades),
                  selected = 'Total')
    }
  })
  

  
  # --- DataFrame filtrado ---
  output$serie_plot <- renderPlotly({
    df <- datos_total
    
    # Filtro de año
    df <- df %>% filter(Ano >= input$year_min & Ano <= input$year_max)
    
    # Filtro por tipo
    df <- df %>% filter(Tipo == input$tipo)
    
    # Filtro por categoría
    if (input$categoria != "Todos") {
      df <- df %>% filter(Categoria == input$categoria)
    }
    
    # Filtro de municipio
    if(!("Todos" %in% input$muni)){
      df <- df %>% filter(Municipio %in% input$muni)
    }
  })
  
  # --- Resetear filtros ---
  observeEvent(input$reset_filters, {
    updateSelectInput(session, 'year_min', selected = min(years))
    updateSelectInput(session, 'year_max', selected = max(years))
    updateSelectInput(session, 'tipo', selected = 'Geografia')
    updateSelectInput(session, 'muni', selected = 'Todos')
  })
  
  
  
  kpis <- data.frame(
    id = c("c1","c2","c3","c4","c5"),
    title = c("IPS con Psicología", "IPS con Psiquiatría", "Camas de Psiquiatría",
              "Camas de cuidado agudo mental", "Camas de farmacodependencia"),
    value = c("12,302","8,541","1,230","567","325"),
    subtitle = c("Dato 2024","Dato 2024","Dato 2024","Dato 2024","Dato 2024"),
    stringsAsFactors = FALSE
  )
  
  output$kpi_cards <- renderUI({
    lapply(1:nrow(kpis), function(i){
      make_metric_card(
        id = kpis$id[i],
        title = kpis$title[i],
        value = kpis$value[i],
        subtitle = kpis$subtitle[i]
      )
    })
  })
  
  

}