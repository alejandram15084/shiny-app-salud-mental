library(shiny)
library(shinydashboard)
library(readr) #Lectura CSV
library(dplyr) #Manipulación de datos
library(plotly) #Gráficos interactivos
library(leaflet) #Mapas interactivos
library(DT) #Tablas interactivas
library(shinyWidgets) #Inputs
library(tidyverse) 
library(janitor) #Limpieza de datos
library(purrr) #Map
library(shinyjs) #Funciones para Shiny
library(bs4Dash) #Estilo de dashboard
library(echarts4r) #Gráficos con la librería JS Echarts

# --- Ruta a los datos  ---
ruta_sexo <- "C:/Users/aleja/Desktop/DashboardSM/data/sexo"
ruta_edad <- "C:/Users/aleja/Desktop/DashboardSM/data/edad"
ruta_geografia <- "C:/Users/aleja/Desktop/DashboardSM/data/geografia"

# --- Leer BD geografía ---
archivos_geografia <- list.files(path = ruta_geografia, pattern = "\\.csv$", full.names = TRUE) #buscar todos los archivos de la carpeta
datos_geografia <- lapply(archivos_geografia, 
                     function(file){
                       df <- read_csv(file, show_col_types = FALSE)
                       municipio <- gsub("1\\.|\\.csv", "", basename(file)) #extraer el nombre del municipio del archivo
                       df$Municipio <- municipio 
                       df <- df %>%
                         mutate(
                           Categoria = NA,    # columna para unificar
                           Tipo = "Geografia"
                         ) %>%
                         select(Municipio, Indicador1, Ano, Tipo, Categoria, Valor1) #categorias de interes
                       return(df)
                     }) %>% bind_rows()



# --- Leer BD sexo ---
archivos_sexo <- list.files(path = ruta_sexo, pattern = "\\.csv$", full.names = TRUE) #buscar todos los archivos de la carpeta

datos_sexo <- lapply(archivos_sexo, 
                     function(file){
                       df <- read_csv(file, show_col_types = FALSE)
                        municipio <- gsub("2\\.|\\.csv", "", basename(file)) #extraer el municipio del nombre del archivo
                        df$Municipio <- municipio 
                        df <- df %>%
                          mutate(
                            Categoria = sexo,    # columna unificada
                            Tipo = "Sexo"
                          ) %>%
                          select(Municipio, Indicador1, Ano, Tipo, Categoria, Valor1) #categorias de interes
                        return(df)
                      }) %>% bind_rows()


# --- Leer BD edad ---
archivos_edad <- list.files(path = ruta_edad, pattern = "\\.csv$", full.names = TRUE)

datos_edad <- lapply(archivos_edad, 
                     function(file){
                       df <- read_csv(file, show_col_types = FALSE)
                        municipio <- gsub("3\\.|\\.csv", "", basename(file))
                        df$Municipio <- municipio
                        df <- df %>%
                          mutate(
                            Categoria = Grupo_Etareo,  # columna unificada
                            Tipo = "Edad"
                          ) %>%
                          select(Municipio, Indicador1, Ano, Tipo, Categoria, Valor1) #categorias de interes
                        return(df)
                      }) %>% bind_rows()


# --- Unir todo ---
datos_total <- bind_rows(datos_sexo, datos_edad, datos_geografia)


# --- Normalizar categorías ---
datos_total <- datos_total %>%
  mutate(Categoria = str_to_title(  #Pone mayúscula inicial
      trimws(Categoria))  # elimina espacios extras
  )

# --- Extraer variables útiles ---
years <- sort(unique(datos_total$Ano)) #años disponibles
sexos <- sort(unique(na.omit(datos_sexo$Categoria))) #categorías de sexo
edades <- sort(unique(na.omit(datos_edad$Categoria))) #grupos de edad
municipios <- sort(unique(datos_total$Municipio)) #lista de municipio


# --- Funciones reutilizables ---
make_metric_card <- function(id, title, value, subtitle = NULL){
  tags$div(class = 'metric-card',
           id = id,
           tags$div(class = 'metric-title', title),
           tags$div(class = 'metric-value', value),
           if(!is.null(subtitle)) tags$div(class = 'metric-subtitle', subtitle)
  )
}


#names(datos_total)

#unique(datos_total$Categoria)

# Guardar base unificada
#write_csv(datos_total, "C:/Users/aleja/Desktop/DashboardSM/data/datos_total.csv")

