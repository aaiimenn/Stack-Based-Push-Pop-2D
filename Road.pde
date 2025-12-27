// Define a Road interface
interface Road {
  void drawRoad();
  void drawWalkingPath(); }

// class implements road
class RoadDrawing implements Road {
  void drawRoad() {  // drawing road 
    noStroke();
    fill(100); // Gray color for road
    rect(0, height - 150, width, 90); // rectangle as road
    fill(255); // White color for lines
    int lineSpacing = 70; // Spacing between lines
    int lineHeight = 8; // Height of lines
    int numLines = width / lineSpacing; // Number of lines to draw
    for (int i = 0; i < numLines; i++) {
      rect(i * lineSpacing + lineSpacing / 2, height - 105 - lineHeight / 2, lineSpacing / 2, lineHeight); }} // Draw each line
  
  void drawWalkingPath() {
    fill(178, 245, 127); // Green color for the walking path
    rect(0, height - 60, width, 60); }} 
 
// creating and display instances of RoadDrawing
void drawRoad() {
  Road roadDrawing = new RoadDrawing();
  roadDrawing.drawRoad(); }

void drawWalkingPath() {
  Road roadDrawing = new RoadDrawing();
  roadDrawing.drawWalkingPath(); }
