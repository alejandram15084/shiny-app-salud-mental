ui <- dashboardPage(
  skin = "black", #tema base
  
  # --- HEADER  ---
  dashboardHeader(
    title = tagList(
      icon("home", class = "fa-2x")
    ),
    
    #Contenedor título y subtítulo
    tags$div(
      class = "header-tittle",
      div("Dashboard de Salud Mental", class = "main-title"),
      span("Oriente Antioqueño", class = "sub-title")
    )
  ),
  
  # --- SIDEBAR  ---
  dashboardSidebar(
    sidebarMenu(
      menuItem("Indicadores de salud mental", tabName = "indicadores", icon = icon("chart-line")),
      menuItem("Tasa de intento de suicidio", tabName = "suicido", icon = icon("heartbeat")),
      menuItem("Indicador de demencia", tabName = "demencia", icon = icon("brain")),
      menuItem("Uso de servicios", tabName = "servicios", icon = icon("hospital"))
    )
  ),
  
  # --- BODY  ---
  dashboardBody(
    #Enlace CSS
    includeCSS("www/custom.css"),
    

    tabItems(
      
      # ---- TAB PRINCIPAL INDICADORES ----
      tabItem(tabName = "indicadores",
              
              
              # Pestaña con botones
              fluidRow(
                column(width = 12,
                       tags$div(
                         id = 'tabs-area', #cards-area
                         class='tabs-container',
                                tags$button(class='tab-pill active', `data-tab`='infra', 'Infraestructura'),
                                tags$button(class='tab-pill', `data-tab`='anos', 'Años perdidos'),
                                tags$button(class='tab-pill', `data-tab`='atencion', 'Atención'),
                                tags$button(class='tab-pill', `data-tab`='hospital', 'Hospitalización'),
                                tags$button(class='tab-pill', `data-tab`='mortalidad', 'Mortalidad')
                                #uiOutput("kpi_cards") #usar JS o Shiny listenert para que los botnes cambien contenido
                       )
                    )
                  ),
              
              
              
              # Panel de filtros (años, tipo, categoría, municipios, reset)
              box(width = 12, status = 'primary', solidHeader = TRUE, collapsible = FALSE,
                  div(class='filter-panel',
                      fluidRow(
                        column(2, selectInput('year_min','Año desde', choices = years, selected = min(years))),
                        column(2, selectInput('year_max', 'Año hasta', choices = years, selected = max(years))),
                        
                        
                        # Selección de tipo (sexo / edad / geografia) ---
                        column(2, selectInput('tipo', 'Tipo', 
                                              choices = c('Geografia', 'Sexo', 'Edad'), 
                                              selected = 'Geografia')),
                        
                        # Categoría según el tipo
                        column(3, uiOutput('categoria_ui')),
                        
                        column(3, selectInput('muni', 'Municipios', 
                                              choices = c('Todos', municipios), 
                                              multiple = TRUE)),
                        
                        column(12, br()), # salto de línea
                        
                        column(3, actionButton('reset_filters', 'Limpiar filtros', icon = icon('times')))
                        
                        
                            )
                  )
              ),
              

              
              # KPI - Tarjetas
              fluidRow(
                column(
                  width = 12,
                  tags$div(
                    id = 'cards-area',
                    class = 'sortable-container',
                    make_metric_card('c1','IPS con Psicología', '12,302', '2025'),
                    make_metric_card('c2','IPS con Psiquiatría', '4,520', '2025'),
                    make_metric_card('c3','Camas de Psiquiatría', '1,230', 'Actualizado'),
                    make_metric_card('c4','Camas de cuidado agudo mental', '940'),
                    make_metric_card('c5','Camas de farmacodependencia', '310')
                  )
                )
              ),
      ), 
      
      # ---- OTROS TABS ----
      tabItem(tabName = 'suicido', h3('Tasa de intento de suicidio')),
      
      
      tabItem(tabName = 'demencia', h3('Indicador de demencia')),
      
      
      tabItem(tabName = 'serv', h3('Uso de servicios'))
    )
  ),



)
