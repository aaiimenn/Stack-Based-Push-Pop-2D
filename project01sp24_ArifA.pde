// Aimen Arif, 300180082

PImage sunImage; 
int current_frame = 0;
int num_frames = 3;

// variable for lights in room in third frame
boolean roomlight_on = false; // Initial state of the lights

// variables for custom button for second frame
int buttonX = 210; int buttonY = 160;           
int button_width = 100; int button_height = 40;   
color button_color = color(255);    
String button_text = "Pause Rain"; 

// Dropdown menu variables
String[] dropdown_options = {"Frame 1", "Frame 2", "Frame 3"};
boolean dropdown_open = false;
int dropdownX = 10; int dropdownY = 150; // x and y-coordinates
int dropdown_width = 100;  int dropdown_height = 20; // Height of each dropdown option, // Width of the dropdown
int option_selected = -1; // Index of the selected option (-1 for none)

// variable for human
boolean onReading = false; // Flag to track whether the human is reading

// ArrayLists for storing
ArrayList<Bird> birds = new ArrayList<Bird>();
ArrayList<Vehicle> vehicles = new ArrayList<Vehicle>(); 
ArrayList<Human> humans;

// Variables for street performer
float streetPerformerX, streetPerformerY; // Coordinates of the street performer
boolean ballJuggle_On = false; // Flag to track if juggling is enabled
boolean waving = false; // Flag to track if the street performer is waving

// Define variables for rain
int num_raindrops = 500; // Number of raindrops
float[] rain_X = new float[num_raindrops]; // X coordinates of raindrops
float[] rain_Y = new float[num_raindrops]; // Y coordinates of raindrops
float[] rain_speed= new float[num_raindrops]; // Speed of raindrops
// variables for rain in second frame
boolean onRain = true; // Variable to control rain state
// Global variable to track if rain is currently stopped
boolean isRainStopped = false;

// Human object
Human human;

void setup() {
  size(700, 400);
  humans = new ArrayList<Human>();
  sunImage = loadImage("sun.png");
  streetPerformerX = width - 230; // Initial X position for street performer
  streetPerformerY = height - 40; // Initial Y position for street performer
 
  // Create vehicles
  vehicles.add(new RedCar(-10, height - 150, color(220, 197, 240), 4.5)); // purple 
  vehicles.add(new PurpleCar(-50, height - 100, color(255, 0, 0), 2.8)); // Red vehicle

  // Initialize raindrops randomly across the screen
  for (int i = 0; i < num_raindrops; i++) {
    rain_X[i] = random(width); // Random X coordinate
    rain_Y[i] = random(-height, 0); // Random Y coordinate above the screen
    rain_speed[i] = random(5, 10);  }// Random speed

  // Create birds
  for (int i = 0; i < 10; i++) {
    birds.add(new Sparrow(random(width), random(-90, height / 1))); }

  // Create humans
  for (int i = 0; i < 5; i++) {
    humans.add(new Person(random(width), height - 40)); }} // Example of creating a Person object
 

void draw() {
  // Set background color based on the current frame
  if (current_frame == 0) {
    background(207, 252, 252); 
  } else {
    background(150); } 
  
  // Remove strokes for buildings and other elements
  noStroke();
  drawBackground(current_frame);
  drawSun(); // Draw the sun
  drawClouds();
  drawRoad();
  drawWalkingPath();
  drawTrees();

  // Draw vehicles
  for (Vehicle v : vehicles) {
    v.display();
    v.move(); }
  stroke(0); // Black color for stroke

  // Check if the humans list is not empty
  if (!humans.isEmpty()) {
    // Assign the first human object from the list to the human variable
    human = humans.get(0);
  
    // Check if the human is inside the home in the third frame
    if (current_frame == 2 && human.x > 200 && human.x < 350 && human.y > height / 2 - 100 && human.y < height / 2 + 100) {
      // If human is inside the home, do not display it
    } else {
      human.display(); }}  // draw human present 

// Draw street performer only in the second frame
  if (current_frame == 1) {
    streetPerformer performer = new streetPerformer(streetPerformerX, streetPerformerY);
    performer.display(); // Draw the street performer
    performer.drawStreetPerformer(); // draw specific elements for street performer
    
    if (onReading) {
      // Display comment above human
      fill(255);
      textSize(15);
      textAlign(CENTER);
      text("I like your moves!", human.x + 60, human.y - 37); }}

  // Draw reading animation if onReading is true
  if (onReading) {
    human.drawReadingAnimation();
  } else {
    // Draw walking animation
    human.walk(); }
  
  // Draw rain if it's the second frame and rain is on
  if (current_frame == 1 && onRain) {
    drawRain(); }
 
  // Draw birds in the first frame
  if (current_frame == 0) {
    for (Bird b : birds) {
      b.display();
      b.update(); }}
 
  // Draw custom button if it's the second frame
  if (current_frame == 1) {
    drawCustomButton(); }
  
  // Draw dropdown menu
  drawDropdownMenu(); }


void drawBackground(int frameIndex) {
  // buildings based on background flames
  if (frameIndex == 0) {
    drawFirstFrameBuildings();
  } else if (frameIndex == 1) {
    drawSecondFrameBuildings();
  } else if (frameIndex == 2) {
    drawThirdFrameBuildings(); }}


void drawDropdownMenu() {
  noStroke();
  textSize(14);
  fill(238, 255, 46);
  rect(dropdownX, dropdownY, dropdown_width,  dropdown_height);
  fill(0);
  textAlign(LEFT, CENTER);
  text("Select a frame", dropdownX + 5, dropdownY +  dropdown_height / 2);

  // Check if the dropdown is expanded
  if (dropdown_open) {
    // Drawing dropdown options
    for (int i = 0; i < dropdown_options.length; i++) {
      if (i == option_selected) {
        fill(150);
      } else {
        fill(255); }
      rect(dropdownX, dropdownY + (i + 1) * ( dropdown_height), dropdown_width,  dropdown_height);
      fill(0);
      textAlign(LEFT, CENTER);
      text(dropdown_options[i], dropdownX + 5, dropdownY + (i + 1) * ( dropdown_height) +  dropdown_height / 2); }}}


void drawCustomButton() {
  // Check if the sketch is in the second frame
  if (current_frame == 1) {
    // Check if the mouse is hovering over the button
    boolean isHovering = mouseX > buttonX && mouseX < buttonX + button_width && mouseY > buttonY && mouseY < buttonY + button_height;

    // Set button color based on hover state
    if (isHovering) {
    } else {
      fill(button_color); }
    
    noStroke();
   fill(238, 255, 46);
    // Draw button rectangle
    rect(buttonX, buttonY, button_width, button_height);

    // Draw button text
    fill(0); // Text color
    textAlign(CENTER, CENTER);
    textSize(16);
    text(button_text, buttonX + button_width / 2, buttonY + button_height / 2);

    // Check if mouse is clicked and hovering over the button
    if (mousePressed && isHovering) {
      toggleRain(); // Toggle rain state
      // Prevent multiple toggles per click
      delay(200); }}}

void toggleRain() {
  // Toggle rain state
  isRainStopped = !isRainStopped;
  
  // If rain was stopped, resume it; otherwise, stop it
  if (isRainStopped) {
    for (int i = 0; i < num_raindrops; i++) {
     rain_speed[i] = 0; }
  } else {
    for (int i = 0; i < num_raindrops; i++) {
     rain_speed[i] = random(5, 10); }}}
     
   
   
   
// -----------------------------------------------------------------   
   
   
   
void mousePressed() {
  // Toggle waving flag when mouse is pressed
  waving = !waving;
  // if the mouse is has pressed the button
  if (current_frame == 1 && mouseX >= buttonX && mouseX <= buttonX + button_width &&
      mouseY >= buttonY && mouseY <= buttonY + button_height) {
    onRain = !onRain; } // trigger rain 
  
  // if mouse has pressed dropdown button
  if (mouseX > dropdownX && mouseX < dropdownX + dropdown_width && mouseY > dropdownY && mouseY < dropdownY +  dropdown_height) {
    dropdown_open = !dropdown_open; // trigger the opening of the mennu
  } else if (dropdown_open) {
    for (int i = 0; i < dropdown_options.length; i++) {     // if mouse is inside any of the dropdown options
      if (mouseX > dropdownX && mouseX < dropdownX + dropdown_width && mouseY > dropdownY + (i + 1) * ( dropdown_height) && mouseY < dropdownY + (i + 1) * ( dropdown_height) +  dropdown_height) {
        option_selected = i;   // Select the clicked option
        dropdown_open = false;
        // Switch frames based on the selected option
        switch (option_selected) {
          case 0:
            current_frame = 0;
            break;
          case 1:
            current_frame = 1;
            break;
          case 2:
            current_frame = 2;
            break; }}}}
            
 // sparrows from birds class to be added in the arraylisr
for (int i = 0; i < 10; i++) {
    birds.add(new Sparrow(random(width), random(-90, height / 1))); }}
    
    
void keyPressed() {
  if (key == 'n') {
    onReading = !onReading;  // human reads newspaper on first frame
  } else if (key == 'j') {
    ballJuggle_On = !ballJuggle_On; // streetperformer juggles on c
  } else if (key == 'c') {
    if (current_frame == 1) { // if second frame
      // Stop walking and comment on street performer
      onReading = true; }}

  // human moves to road to go to house, and resume cars when the human gets out of the way
  if (current_frame == 2) { // if on third frame
    if (keyCode == LEFT) {
      // Move human left
      human.x -= 5;
    } else if (keyCode == RIGHT) {
      // Move human right
      human.x += 5;
    } else if (keyCode == UP) {
      // Move human up
      human.y -= 5;
    } else if (keyCode == DOWN) {
      // Move human down
      human.y += 5; }}
   
    for (Vehicle v : vehicles) {  
      float vehicleFront = v.x + 300; 
      float vehicleBack = v.x; 
      float vehicleTop = v.y; 
      float vehicleBottom = v.y + 30; 
      
      if (human.x < vehicleFront && human.x + 10 > vehicleBack && human.y < vehicleBottom && human.y + 10 > vehicleTop) {
        v.speed = 0; // if human gets in the way then car stops
      } else {
        v.speed = 4; }}} // else resumes bck
   
void mouseClicked() {
  // Check if the mouse click is within the toggle switch area
  if (mouseX > 225 && mouseX < 275 && mouseY > height / 2 + 25 && mouseY < height / 2 + 75) {
    // Toggle the state of the lights
    roomlight_on = !roomlight_on; }}
