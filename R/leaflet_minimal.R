

# leaflet::providers$Stadia.* # Quarto book authentication bug

#' @title Minimal Map by \CRANpkg{leaflet}
#' 
#' @description
#' To create a minimal map by \CRANpkg{leaflet} containing an optional \link[sf]{sf} input.
#' 
#' @param x (optional) an \link[sf]{sf} object
#' 
#' @param ... additional parameters of the function [st_transform_all()]
#' 
#' @returns
#' The function [leaflet_minimal()] returns a \link[leaflet]{leaflet} object.
#' 
#' @examples
#' leaflet_minimal()
#' 
#' @importFrom htmlwidgets onRender
#' @importFrom leaflet leaflet addTiles addProviderTiles providers addLayersControl layersControlOptions
#' @keywords minimal-map leaflet
#' @export
leaflet_minimal <- \(x, ...) {
  
  z <- if (missing(x)) {
    leaflet()
  } else {
    if (inherits(x, what = 'sf')) {
      x <- x |> 
        st_transform_all(...)
    }
    leaflet(data = x)
  }
  
  z |>
    addTiles(
      group = 'OpenStreetMap'
    ) |>
    addProviderTiles(
      providers$Esri.WorldImagery, 
      group = 'Satellite'
    ) |>
    addLayersControl(
      baseGroups = c('OpenStreetMap', 'Satellite'),
      options = layersControlOptions()
    ) |>
    onRender(
      jsCode = system.file('js', 'userLoc.js', package = 'sf.tzh') |> # by Gemini!
        readLines() |>
        paste(collapse = '\n')
    )
  
}





