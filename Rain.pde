interface Rain {
  void drawRain(); }

class Raining implements Rain {
  void drawRain() {
  pushMatrix();
  stroke(218, 230, 229); 
  
  // Drawing each raindrop
  for (int i = 0; i < num_raindrops; i++) {
    // Move raindrop downwards
    rain_Y[i] +=rain_speed[i];
    if (rain_Y[i] > height) {  // Wrap raindrop to the top if it goes below the screen
      rain_Y[i] = random(-height, 0); }
    // raindrop
    line(rain_X[i], rain_Y[i], rain_X[i], rain_Y[i] + 10); } // Vertical line representing raindrop
  popMatrix(); }}


void drawRain() {
  Rain Raining = new Raining();
  Raining.drawRain(); }

  
