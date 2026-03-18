library(leaflet)
library(sf)
library(here)
library(dplyr)
library(glue)
library(htmltools)
library(purrr)

dioceses <- read_sf(here("all-dioceses-simplified.geojson"))

dioceses <- mutate(dioceses,
                   numeric = runif(n(), min = 1, max = 4),
                   bool = as.logical(round(runif(n()))))

cBin <- colorBin("YlOrRd", domain = dioceses$numeric)

labels <-
  glue("<p>Number: <strong>{number}</strong></p>", number = round(dioceses$numeric, 2)) |> 
  map(HTML)

leaflet(dioceses) |> 
  addTiles() |> 
  addPolygons(weight = 2,
              fillColor = ~cBin(numeric),
              color = "black",
              label = labels,
              fillOpacity = 0.7)
