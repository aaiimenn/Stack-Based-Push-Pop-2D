abstract class Bird {
    float x, y;
    float vx, vy;
    float wingAngle;
    
    Bird(float x, float y) {
        this.x = x;
        this.y = y;
        vx = random(-1, 1);
        vy = random(-0.5, -1); // controling movement of birds
        wingAngle = 7; }
  
    abstract void display();
    abstract void update(); }


class Sparrow extends Bird {
    Sparrow(float x, float y) {
        super(x, y); }

    void display() {
        fill(0); 
        pushMatrix(); 
        translate(x, y); 
        beginShape();
        vertex(44, 70);
        vertex(46, 71);
        vertex(49, 72);
        vertex(51, 74);
        vertex(54, 76);
        vertex(58, 78);
        vertex(61, 75);
        vertex(63, 73);
        vertex(67, 72);
        vertex(71, 70);
        vertex(68, 69);
        vertex(64, 69);
        vertex(60, 70);
        vertex(57, 71);
        vertex(53, 69);
        vertex(50, 69);
        vertex(47, 69);
        endShape(CLOSE);
        popMatrix();  }

    void update() {
        x += vx;
        y += vy;
        if (y > height / 2) { // Limit sparrows to fly only in the top 
            y = 0; // Resets sparrow's position to the top
            x = random(width);  }// Randomize x position
        wingAngle = sin(frameCount * 0.1) * 30; }} // Flap wings
