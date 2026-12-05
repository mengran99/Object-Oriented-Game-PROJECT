Submarine submarine;
Rock[] rocks = new Rock[4];
Fish[] fishes= new Fish[4];
TreasureChest treasure;
Seaweed seaweed1;
Seaweed seaweed2;
Seaweed seaweed3;
boolean startGame= false;
boolean gameOver = false;
boolean victory = false;
int treasureTimer = 0;

void setup(){
  size(400,400);
  
  submarine = new Submarine();
  treasure = new TreasureChest(-40,30);
 // create rocks
 

rocks[0] = new Rock(0, 380, 70, 100);
rocks[1] = new Rock(100, 370, 90, 140);
rocks[2] = new Rock(220, 390, 80, 110);
rocks[3] = new Rock(340, 365, 100, 160);
 
 // create fish
 fishes[0] = new Fish(40,80,1,30);
 fishes[1] = new Fish(330,120,1.5,55);
 fishes[2] = new Fish(70,250,0.8,35);
 fishes[3] = new Fish(350,280,1.2,30);
 
  gameOver= false;
 
  
  seaweed1= new Seaweed(60,400);
  seaweed2= new Seaweed(200,400);
  seaweed3= new Seaweed(340,400);
}

void draw(){
  background(100,200,230);
if (startGame == true && gameOver == false && victory == false) {
   
  submarine.update();
  submarine.display();
  treasureTimer++;
  
  if (treasureTimer > 480){
    treasure.update();
    treasure.display();
  }

  
  // display rocks
  for ( int i=0; i< rocks.length; i++){
    rocks[i].display();
  }
  
   // display seaweed
  seaweed1.display();
  seaweed2.display();
  seaweed3.display();
  
  // display fish
  for( int i=0; i< fishes.length; i++){
    fishes[i].update();
    fishes[i].display();
  }
  
  // check the rock collision
  for(int i=0; i< rocks.length; i++){
    
  if (dist(submarine.position.x, submarine.position.y, rocks[i].x, rocks[i].y)<75){
    gameOver = true;
  }  
}


// check the fish collision
for(int i=0; i< fishes.length; i++){
  
if (dist(submarine.position.x,submarine.position.y,
fishes[i].x,fishes[i].y)<25+ fishes[i].fishSize/2){
  gameOver = true;
}
}

// check victory
if(gameOver == false && treasureTimer > 480){
if (dist(submarine.position.x, submarine.position.y, treasure.x, treasure.y)<65){
  victory = true;
}
}
}

// GAME OVER
if (gameOver == true) {
  fill(255, 0, 0);
  textAlign(CENTER);
  textSize(30);
  text("GAME OVER", width/2, height/2);

  fill(255);
  textSize(18);
  text("Click to Restart", width/2, height/2 + 40);
} 
  
 // VICTORY
 if (victory == true){
   fill(255,220,0);
   textAlign(CENTER);
   textSize(30);
   text("YOU WIN", width/2, height/2);
   
   fill(255);
   textSize(18);
   text("Click to Restart", width/2,height/2+40);
 }
   


// START GAME
if (startGame == false) {
  fill(255);
  textAlign(CENTER);
  textSize(25);
  text("Treasure Hunt", 200, 150);

  fill(50, 100, 150);
  rect(130, 210, 140, 50);

  fill(255);
  textSize(18);
  text("START GAME", 200, 242);
}
}

//mousePressed

void mousePressed() {
  if (startGame == false) {
    if (mouseX > 130 && mouseX < 270 &&
        mouseY > 210 && mouseY < 260) {
      startGame = true;
    }
  } 
  else if (gameOver == true || victory == true) {
    restartGame();
  } 
}
    void restartGame() {
  submarine = new Submarine();
   fishes[0] = new Fish(40,80,1,30);
 fishes[1] = new Fish(330,120,1.5,55);
 fishes[2] = new Fish(70,250,0.8,35);
 fishes[3] = new Fish(350,280,1.2,30);
  gameOver= false;
  victory = false;
  
  treasureTimer =0;
  treasure.x = -40;
  }
  
  
