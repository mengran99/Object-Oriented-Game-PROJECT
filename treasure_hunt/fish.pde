// test

class Fish {
  float x;
  float y;
  float speed;
  float fishSize;

  Fish(float tempX, float tempY, float tempSpeed, float tempSize) {
    x = tempX;
    y = tempY;
    speed = tempSpeed;
    fishSize = tempSize;
  }

  void update() {
    x = x + speed;

    if (x > width + fishSize) {
      x = -fishSize;
    }
  }

  void display() {
    noStroke();

    // fish body
    fill(190, 105, 75);
    ellipse(x, y, fishSize, fishSize * 0.6);

    // fish tail
    triangle(
      x + fishSize * 0.4, y,
      x + fishSize * 0.75, y - fishSize * 0.3,
      x + fishSize * 0.75, y + fishSize * 0.3
    );

    // fish eye
    fill(0);
    ellipse(x - fishSize * 0.2, y - 2, 4, 4);
  }
}
