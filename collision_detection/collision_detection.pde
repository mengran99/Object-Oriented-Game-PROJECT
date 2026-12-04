class Rock{
  float x;
  float y;
  float rockWidth;
  float rockHeight;
  
  Rock(float tempX, float tempY, float tempWidth, float tempHeight){
   x=tempX;
   y=tempY;
   rockWidth= tempWidth;
   rockHeight= tempHeight;
  }
  
  
  void display(){
    noStroke();
   
     // rect rocks
  fill(75,80,90);
  rect(x-25,y-50,50,100);
  
  fill(105,110,120);
  rect(x-15,y-70,30,70);
  
  fill(80, 85, 95);
rect(x - rockWidth / 2, y - rockHeight / 2,
     rockWidth, rockHeight);
    
    
    fill(90,90,100);
    ellipse(x,y,rockWidth,rockHeight);
    
    
    fill(120,120,130);
    ellipse(x-15,y-10,rockWidth*0.5, rockHeight*0.6);
 
  }
}
