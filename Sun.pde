interface Sun {
  void drawSun(); }

class Sunny implements Sun {
void drawSun() {
  if (current_frame == 1) { // custom filter
    tint(128, 128, 128); } // Set RGB values to create a gray tint 
  image(sunImage, 40, 10, 100, 100); // Adjust the position and size as needed
  // Resetting the tint to avoid affecting other elements
  noTint(); }}
  
  void drawSun() {
    Sun Sunny = new Sunny();
    Sunny.drawSun(); }
 
