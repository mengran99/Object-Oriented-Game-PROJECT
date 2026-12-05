class TreasureChest{
  
  float x;
  float y;
  float speed = 1.5;
  
  TreasureChest(float tempX, float tempY){
    x= tempX;
    y= tempY;
  }
  
  void update(){
    x = x+ speed;
    
    if(x>width +40){
      x= -40;
    }
  }
  
  void display(){
    fill(140,80,30);
    rect(x-20,y-10,40,25);
    
    fill(180,110,40);
    rect(x-20,y-20,40,12);
    
    fill(255,220,0);
    rect(x-4,y-8,8,12);
  }
}
