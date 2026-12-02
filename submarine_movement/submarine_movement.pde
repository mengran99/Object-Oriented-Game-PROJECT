Submarine submarine;

void setup(){
  size(400,400);
  
  submarine = new Submarine();
}

void draw(){
  background(100,200,230);
  
  submarine.update();
  submarine.display();
}
