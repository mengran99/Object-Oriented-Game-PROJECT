class Seaweed{
  float x;
  float y;
  
  Seaweed(float tempX, float tempY){
    x= tempX;
    y= tempY;
  }
  
  void display(){
    stroke(30,130,60);
    strokeWeight(5);
    
    line(x,y,x-10,y-30);
    line(x-10,y-30,x-5,y-55);
    line(x-5,y-55,x-15,y-75);
    
    
    line(x,y,x+10,y-25);
    line(x+10,y-25,x+5,y-50);
    
    noStroke();
  }
}
