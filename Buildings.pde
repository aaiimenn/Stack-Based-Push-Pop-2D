interface Buildings {
  void drawFirstFrameBuildings();
  void drawSecondFrameBuildings();
  void drawThirdFrameBuildings(); }

class frameBuildings implements Buildings {
void drawFirstFrameBuildings() {
  fill(224, 97, 85);
  rect(150, height / 2 - 80, -110, height / 2 + 50); // Building 2 
  fill(246, 247, 158); 
  rect(150, height / 2 - 50, 100, height / 2 + 50); // Building 2
  fill(255); // Color for vertical rectangles
  rect(175, height / 2 - 20, 20, 100);
  rect(205, height / 2 - 20, 20, 100);
  fill(207, 212, 210); 
  rect(300, height / 2 - 100, 120, height / 2 + 100); // Building 3
  fill(5, 129, 173); // White color for windows
  for (int i = 0; i < 4; i++) {
    rect(320, height / 2 - 80 + i * 40, 70, 30); 
    rect(350, height / 2 - 80 + i * 40, 50, 30); } 
  fill(255, 170, 51); 
  rect(450, height / 2 - 80, 90, height / 2 + 80); // Building 4
  fill(255, 240, 219);
  rect(470, height / 2 - 50, 20, 70); 
  rect(490, height / 2 - 50, 20, 70); 
  fill(56, 172, 255); 
  rect(550, height / 2 - 120, 70, height / 2 + 120); // Building 5
  fill(255, 170, 51); 
  rect(650, height / 2 - 150, 80, height / 2 + 150); // Building 6
  fill(120); 
  rect(750, height / 2 - 100, 100, height / 2 + 100); }// Building 7

void drawSecondFrameBuildings() {
  fill(255, 188, 54);
  rect(650, height / 2 - 100, 70, height / 2 + 120); // Building 1
  fill(5, 129, 173);
  rect(655, height / 2 - 80, 60, 20); 
  rect(655, height / 2 - 40, 60, 20); 
  rect(655, height / 2, 60, 20); 
  fill(255, 102, 102);
  rect(200, height / 2 - 50, 120, height / 2 + 50); // Building 2
  fill(49, 224, 219);
  rect(400, height / 2 - 100, 80, height / 2 + 100); // Building 3
  fill(255); 
  rect(420, height / 2 - 80, 40, 20); 
  rect(420, height / 2 - 40, 40, 20); 
  fill(235, 213, 195);
  rect(550, height / 2 - 80, 90, height / 2 + 80); // Building 4
  fill(255);
  rect(50, height / 2 - 100, 130, height / 2); // Building 5
  fill(5, 129, 173); 
  rect(70, height / 2 - 80, 90, 20); 
  rect(70, height / 2 - 40, 90, 20); }

void drawThirdFrameBuildings() {
  fill(157, 201, 207);
  rect(50, height / 2 - 100, 120, height / 2 + 100); // Building 1
  fill(255); 
  rect(70, height / 2 - 80, 20, 120); 
  rect(110, height / 2 - 80, 50, 120); 

  // Home building
  fill(209, 164, 96);
  rect(200, height / 2 - 100, 150, height / 2 + 100); // Building 2
  fill(255);
  textSize(20);
  textAlign(CENTER);
  text("Home", 275, height / 2 - 10); // Adjust the position as needed
  if (roomlight_on) {
    fill(107, 179, 255); // Yellow color for lights on
  } else {
    fill(50); } // Dark gray color for lights off
  rect(240, height / 2 - 100, 70, 70);

  fill(209, 164, 96); // Same color as the building
  triangle(200, height / 2 - 100, 350, height / 2 - 100, 275, height / 2 - 150); // Top triangle
  
  // door
  fill(102, 51, 0); 
  rect(290, height / 2, 40, 80); 
  fill(255, 215, 0); // Gold color knob
  ellipse(320, height / 2 + 40, 5, 5); // Door handle
  fill(255, 61, 81);
  rect(400, height / 2 - 200, 100, height / 2 + 200); // Building 3
  fill(255); 
  rect(420, height / 2 - 180, 20, 170);
  rect(460, height / 2 - 180, 20, 170); 
  fill(160);
  rect(600, height / 2 - 150, 120, height / 2 + 150); // Building 4
  fill(255); 
  rect(620, height / 2 - 130, 20, 120);
  rect(660, height / 2 - 130, 20, 120); 
  fill(190);
  rect(750, height / 2 - 180, 80, height / 2 + 180); // Building 5
  fill(255); 
  rect(770, height / 2 - 160, 20, 150); 
  rect(810, height / 2 - 160, 20, 150); 

// toggle switch
  drawToggleSwitch(250, height / 2 + 50, 50, roomlight_on); }
  void drawToggleSwitch(float x, float y, float size, boolean state) {
  fill(238, 255, 46); // Draw a toggle switch
  rect(x - size / 2, y - size / 2, size, size / 2);
  // Draw switch handle
  fill(state ? color(0, 255, 0) : color(255, 0, 0)); // Green if lights are on, red if off
  ellipse(x + (state ? size / 4 : -size / 4), y - size / 4, size / 2, size / 2); }}
  

void drawFirstFrameBuildings() {
  Buildings frameBuildings = new frameBuildings();
  frameBuildings.drawFirstFrameBuildings(); }
  
  void drawSecondFrameBuildings() {
   Buildings frameBuildings = new frameBuildings();
  frameBuildings.drawSecondFrameBuildings(); }
 
  void drawThirdFrameBuildings() {
  Buildings frameBuildings = new frameBuildings();
  frameBuildings.drawThirdFrameBuildings(); }
  
