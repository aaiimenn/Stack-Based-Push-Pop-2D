interface Tree {
  void display(); }

// three level grandparent-parent-child trees - big medium small
// BigTree class that implements the Tree interface
class BigTree implements Tree {
  float x, y;
  BigTree(float x, float y) {
    this.x = x;
    this.y = y; }
    
  void display() {
    noStroke();
    fill(139, 69, 19); // Brown color for tree trunk
    rect(x, y, 40, 80); // Tree trunk
    fill(133, 191, 8); // Green color for tree leaves
    ellipse(x + 20, y - 40, 100, 120); }} 

class MediumTree implements Tree {
  float x, y;
  MediumTree(float x, float y) {
    this.x = x;
    this.y = y; }
  
  void display() {
    noStroke();
    fill(139, 69, 19); // Brown color for tree trunk
    rect(x, y, 20, 45); // Tree trunk
    fill(133, 191, 8); // Green color for tree foliage
    ellipse(x + 10, y - 25, 70, 80);  }} // Tree leaves


class SmallTree implements Tree {
  float x, y;
  SmallTree(float x, float y) {
    this.x = x;
    this.y = y; }
  
  void display() {
    noStroke();
    fill(139, 69, 19); // Brown color for tree trunk
    rect(x, y, 20, 40); // Tree trunk
    fill(133, 191, 8); // Green color for tree foliage
    ellipse(x + 10, y - 20, 60, 50);  }} // Tree leave
 

void drawTrees() {
  // create and displays small trees
  Tree tree1 = new SmallTree(100, height / 2 + 10);
  tree1.display();
  Tree tree2 = new SmallTree(350, height / 2 + 10);
  tree2.display();

  // Create and displays medium trees
  Tree tree4 = new MediumTree(160, height / 2 + 5);
  tree4.display();
  Tree tree5 = new MediumTree(450, height / 2 + 5);
  tree5.display();
  Tree tree6 = new MediumTree(640, height / 2 + 5);
  tree6.display();

  // Create and displays big trees
  Tree tree7 = new BigTree(-20, height / 2 - 30);
  tree7.display();
  Tree tree8 = new BigTree(550, height / 2 - 30);
  tree8.display();
  Tree tree9 = new BigTree(740, height / 2 - 30);
  tree9.display(); }
