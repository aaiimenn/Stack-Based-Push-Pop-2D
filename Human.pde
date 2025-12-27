// Abstract class for the human 
abstract class Human {
  float x; 
  float y; 

  // Constructor to initialize the human
  Human(float x, float y) {
    this.x = x;
    this.y = y; }

  abstract void display();
  abstract void drawReadingAnimation();
  abstract void walk(); }

//  concrete subclass of Human
class Person extends Human {
  // Constructor
  Person(float x, float y) {
    super(x, y); }
    
  void display() {
    fill(182, 48, 227);  // purple head
    ellipse(x, y - 30, 20, 20); 
    line(x, y, x, y - 20); 
    line(x, y, x - 10, y + 20); 
    line(x, y, x + 10, y + 20); 
    line(x, y - 10, x - 10, y - 20); 
    line(x, y - 10, x + 10, y - 20); }
 
  void drawReadingAnimation() { // Implementing the drawReadingAnimation method
    if (current_frame == 0) {
      noStroke();
      fill(200, 150, 100); 
      rect(x - 10, y - 20, 20, 20); 
      fill(255);  //newspaper only in the first frame
      rect(x - 8, y - 23, 16, 3); // Newspaper body
      rect(x - 5, y - 23, 3, 10); }} // Newspaper top part

  void walk() { // walk method 
    x += 2; // human moves horizally
    if (x > width) {
      x = 0; // Resets when human reaches the right edge
      current_frame = (current_frame + 1) % num_frames;  } // Switch to the next background frame
    y = constrain(y, height - 40, height - 20); }}  // Make sure the character stays on the green path


// implementing streetperformer as a human
class streetPerformer extends Human {
    streetPerformer(float x, float y) {
        super(x, y); }
        
    @Override
    void display() {
        pushMatrix();
        fill(25, 38, 156);
        float offset = sin(frameCount * 0.1) * 10;
        ellipse(x, y - 30 + offset, 20, 20);
        line(x, y + offset, x, y - 20 + offset);
        float legOffset = cos(frameCount * 0.1) * 10;
        line(x - 5, y + offset, x - 10, y + 20 + offset + legOffset);
        line(x + 5, y + offset, x + 10, y + 20 + offset - legOffset);
        float armOffset = waving ? sin(frameCount * 0.2) * 20 : 0;
        line(x - 5, y - 10 + armOffset + offset, x - 15, y - 20 + armOffset + offset);
        line(x + 5, y - 10 - armOffset + offset, x + 15, y - 20 - armOffset + offset);
        if (ballJuggle_On) {
            drawBallJuggling(x, y - 30 + offset); }
        popMatrix(); }
    @Override
    void drawReadingAnimation() { }
    @Override
    void walk() { }

    void drawStreetPerformer() { //  street performer's actions
        pushMatrix();
        fill(25, 38, 156);
        float offset = sin(frameCount * 0.1) * 10;
        ellipse(x, y - 30 + offset, 20, 20);
        line(x, y + offset, x, y - 20 + offset);
        float legOffset = cos(frameCount * 0.1) * 10;
        line(x - 5, y + offset, x - 10, y + 20 + offset + legOffset);
        line(x + 5, y + offset, x + 10, y + 20 + offset - legOffset);
        float armOffset = waving ? sin(frameCount * 0.2) * 20 : 0;
        line(x - 5, y - 10 + armOffset + offset, x - 15, y - 20 + armOffset + offset);
        line(x + 5, y - 10 - armOffset + offset, x + 15, y - 20 - armOffset + offset);
        if (ballJuggle_On) {
            drawBallJuggling(x, y - 30 + offset); }
        popMatrix(); }
    
    void drawBallJuggling(float x, float y) { // streetperformers ball juggling method
        noStroke();
        fill(255, 132, 31);
        for (int i = 0; i < 3; i++) {
            float ballX = x + random(-30, 30), ballY = y + random(-30, 30);
            ellipse(ballX, ballY, 10, 10);
            line(ballX - 5, ballY, ballX + 5, ballY);
            line(ballX, ballY - 5, ballX, ballY + 5); }}}
 
