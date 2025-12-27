abstract class Vehicle {
  float x, y;
  color c;
  float speed;
  
  Vehicle(float x, float y, color c, float speed) {
    this.x = x;
    this.y = y;
    this.c = c;
    this.speed = speed; }
  
  abstract void display();
  abstract void move(); }


class RedCar extends Vehicle {
  // Constructor for red RedCar
  RedCar(float x, float y, color c, float speed) {
    super(x, y, c, speed);  }// Call the constructor of the superclass (Vehicle)
 

  void display() {
    // Draw red RedCar
    noStroke();
    fill(c);
    rect(x, y, 60, 30); // Body
    rect(x + 10, y - 20, 35, 20); // Roof
    fill(0);
    ellipse(x + 17, y + 30, 15, 15); // Front wheel
    ellipse(x + 40, y + 30, 15, 15); }// Rear wheel
  

  void move() {
    // Move the red RedCar horizontally
    x += speed;
    // Wrap around when the RedCar moves out of the screen
    if (x > width + 50 || x < -50) {
      x = (speed > 0) ? -50 : width + 50; }}}

class PurpleCar extends Vehicle {
  // Constructor for purple Car
  PurpleCar(float x, float y, color c, float speed) {
    super(x, y, c, speed); } // Call the constructor of the superclass (Vehicle)
   

  void display() {
    // Draw purple car
    noStroke();
    fill(c); // Purple color
    rect(x, y, 60, 30); // Body
    rect(x + 10, y - 20, 35, 20); // Roof
    fill(0);
    ellipse(x + 17, y + 30, 15, 15); // Front wheel
    ellipse(x + 40, y + 30, 15, 15); } // Rear wheel
  

  void move() {
    // Move the purple car horizontally
    x += speed;
    // Wrap around when the car moves out of the screen
    if (x > width + 50 || x < -50) {
      x = (speed > 0) ? -50 : width + 50; }}}
