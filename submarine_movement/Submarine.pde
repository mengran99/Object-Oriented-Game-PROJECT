class Submarine{
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  float subWidth=100;
  float subHeight=40;
  
  Submarine(){
    position = new PVector(200,200);
    velocity = new PVector(0,0);
    acceleration = new PVector(0,0);
  }
  
  void update(){
    acceleration.x = (mouseX- position.x) * 0.01;
    acceleration.y = (mouseY- position.y) * 0.01;
    
    velocity.add(acceleration);
    velocity.mult(0.8);
    position.add(velocity);
    
    position.x = constrain(position.x, subWidth / 2, width- subWidth / 2);
    position.y = constrain(position.y, subHeight / 2, height- subHeight / 2);
    
  }
  
  void display(){
   rectMode(CORNER);
 //tail 
 fill(100,100,110);
 triangle(position.x+35, position.y,position.x+50,position.y-15,position.x+50,position.y+15);
 
 //top fin
    fill(150,150,160);
    triangle(position.x-15,position.y-12,position.x,position.y-28,position.x+10,position.y-12);
    
    //main body
    fill(180,180,190);
    ellipse(position.x, position.y, subWidth, subHeight);
    
    //front part
    fill(150,150,160);
    ellipse(position.x-35, position.y, 20,35);
    
    //cabin
    fill(100,100,110);
    rect(position.x-5, position.y-19,25,12,5);
    
    //cabin window
    fill(100,200,230);
    ellipse(position.x-5, position.y-20,12,8);
  
      //three windows
     fill(70,170,210);
    ellipse(position.x-15, position.y, 9,9);
    ellipse(position.x+5, position.y,9,9);
    ellipse(position.x+25,position.y,9,9);
    
    //propeller
    
    fill(80);
    rect(position.x+47,position.y-3,5,6);
    line(position.x+55,position.y-10,position.x+55,position.y+10);
  }
}
    
   
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
