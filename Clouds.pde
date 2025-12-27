interface CloudsInterface {
  void drawClouds();
  void drawCustomSlider(); }

static final int[] cloudColors = { #B6BAB7, #DCDEDC };
class Clouds implements CloudsInterface {
  
void drawClouds() {
  if (current_frame == 0) {
    fill(cloudColors[0]);
  } else {
    if (current_frame == 1) {
      // Choose a random color index from the array
      int colorIndex = floor(random(cloudColors.length));
      fill(cloudColors[colorIndex]); // Setting fill color to the randomly chosen color
    } else {
      fill(250); }} 
 
   // cloud 1
  ellipse(10, 50, 50, 40);
  ellipse(140, 40, 60, 50);
  ellipse(180, 50, 50, 40);
  ellipse(160, 60, 50, 40);
  // Cloud 2
  ellipse(350, 30, 60, 50);
  ellipse(390, 20, 70, 60);
  ellipse(430, 30, 60, 50);
  ellipse(310, 40, 60, 50);
  ellipse(410, 40, 60, 50);
  // Cloud 3
  ellipse(600, 70, 50, 40);
  ellipse(640, 60, 60, 50);
  ellipse(680, 70, 50, 40);
  ellipse(620, 80, 50, 40);
  ellipse(660, 80, 50, 40);
  stroke(0); 
  
 
  if (current_frame == 0) { // Draw custom slider only in the first frame
    drawCustomSlider(); }}

void drawCustomSlider() { // Slider position
  noStroke();
  float sliderX = 45;
  float sliderY = 130;
  float slider_width = 100;
  float slider_height = 10;
  
  float slider_value = map(mouseX, sliderX, sliderX + slider_width, 0, 255); // controls positoning of pointer slider 
  slider_value = constrain(slider_value, 0, 255);
  if (mousePressed && mouseX >= sliderX && mouseX <= sliderX + slider_width && mouseY >= sliderY && mouseY <= sliderY + slider_height) {   // Update cloud color based on slider value
    cloudColors[0] = color(slider_value); }
  fill(238, 255, 46); // Draw slider track
  rect(sliderX, sliderY, slider_width, slider_height);
    // Draw slider handle
  fill(cloudColors[0]); // Use the first color for the handle
  float sliderHandleX = map(cloudColors[0], 0, 255, sliderX, sliderX + slider_width);
  rect(sliderHandleX - 5, sliderY - 5, 10, slider_height + 10); }}


void drawClouds() {
  CloudsInterface Clouds = new Clouds();
  Clouds.drawClouds(); }

void drawCustomSlider() {
  CloudsInterface Clouds = new Clouds();
  Clouds.drawCustomSlider(); }

  
