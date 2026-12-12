function(el, x) {
  var map = this;
  
  // map.locate({setView: true, maxZoom: 1});
  map.locate({maxZoom: 1});
  
  map.on('locationfound', function(e) {
    L.marker(e.latlng).addTo(map)
    .bindPopup('You: radius of ' + Math.round(e.accuracy) + ' meters')
    .openPopup();
    L.circle(e.latlng, e.accuracy).addTo(map);
  });
  
  map.on('locationerror', function(e) {
    console.warn('Geolocation failed:', e.message);
    alert('Location error: ' + e.message);
  });
}
