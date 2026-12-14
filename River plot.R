# Load libraries
library(tidyverse)
library(maps)
library(sf)
library(plotly)
library(here)

# Set working directory
setwd("/Users//ethanensrud/Desktop/PERSONAL/SAGE/Website/MAP/Final")

# Load data
points <- read.csv("Deschutes River GPS.csv")
points$Value <- as.character(points$Value)

# Load shapefile and extract Deschutes River
oregon <- st_read(dsn = "Shape", layer = "NHDFlowline") %>%
  filter(gnis_name == "Deschutes River") %>%
  st_zm(drop = TRUE, what = "ZM")

# Base river plot
base_plot <- ggplot() + 
  geom_sf(data = oregon) + 
  coord_sf() +
  theme_void()

# Full interactive plot with points
full_plot <- base_plot + 
  geom_point(
    data = points,
    aes(
      x = Longitude,
      y = Latitude,
      color = Value,
      size = Value,
      shape = Value,
      text = paste0(Location, "\n", Description, "\nRiver Mile: ", River.Mile)
    ),
    alpha = 0.8
  ) +
  scale_shape_manual(values = c(17, 20, 4, 18, 18, 18, 18)) +
  scale_size_manual(values = c(2, 2, 2.5, 2.0, 2.2, 2.4, 2)) +
  scale_color_manual(values = c("sandybrown", "grey10", "seagreen3", "royalblue", "royalblue3", "royalblue4", "red3")) +
  theme_void()

# Convert to plotly
River_Plot <- ggplotly(full_plot, tooltip = "text")

# Layout buttons to toggle y-axis views
River_Plot <- River_Plot %>%
  layout(
    updatemenus = list(
      list(
        type = "buttons",
        direction = "right",
        x = 0.1,
        y = 1.1,
        buttons = list(
          list(method = "relayout",
               args = list("yaxis.range", list(44.814672, 45.23863)),
               label = "All"),
          list(method = "relayout",
               args = list("yaxis.range", list(45.13360, 45.23863)),
               label = "Day Trip"),
          list(method = "relayout",
               args = list("yaxis.range", list(45.25, 45.7)),
               label = "Lower Overnight"),
          list(method = "relayout",
               args = list("yaxis.range", list(44.814672, 45.133995)),
               label = "Upper Overnight")
        )
      )
    )
  )

# Show interactive map
River_Plot

