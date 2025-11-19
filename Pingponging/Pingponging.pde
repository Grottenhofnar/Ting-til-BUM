
float bx, by;           // ball position
float bvx = 5, bvy = 4; // ball speed
float ballSize = 20;

float leftX = 40, leftY;
float rightX, rightY;
float paddleW = 15, paddleH = 100;
float paddleSpeed = 6;

boolean wDown = false;
boolean sDown = false;
boolean upDown = false;
boolean downDown = false;


int leftScore = 0, rightScore = 0;

void setup() {
  size(800, 500);
  rectMode(CENTER);
  ellipseMode(CENTER);
  startPositions();
}

void startPositions() {
  bx = width/2;
  by = height/2;
  rightX = width - 40;
  rightY = height/2;
  leftY = height/2;
  // random serve direction
  bvx = random(1) < 0.5 ? 5 : -5;
  bvy = random(-3, 3);
}

void resetPositions() {
  bx = width/2;
  by = height/2;
  bvx = random(1) < 0.5 ? 5: -5;
  bvy = random(-3, 3);
}

void endGame() {
  exit();
}

void keyPressed() {
  if (key == 'w' || key == 'W') wDown = true;
  if (key == 's' || key == 'S') sDown = true;

  if (keyCode == UP) upDown = true;
  if (keyCode == DOWN) downDown = true;
}

void keyReleased() {
  if (key == 'w' || key == 'W') wDown = false;
  if (key == 's' || key == 'S') sDown = false;

  if (keyCode == UP) upDown = false;
  if (keyCode == DOWN) downDown = false;
}

void draw() {
  background(0);

  // Draw center line
  stroke(100);
  for (int i=0; i<height; i+=20) {
    line(width/2, i, width/2, i+10);
  }
  noStroke();

  // Draw ball
  fill(255);
  ellipse(bx, by, ballSize, ballSize);

  // Draw paddles
  rect(leftX, leftY, paddleW, paddleH);
  rect(rightX, rightY, paddleW, paddleH);

  // Draw score
  textSize(32);
  textAlign(CENTER, TOP);
  text(leftScore, width/2 - 50, 20);
  text(rightScore, width/2 + 50, 20);

  // Move ball
  bx += bvx;
  by += bvy;

  // Bounce top/bottom
  if (by - ballSize/2 < 0 || by + ballSize/2 > height) {
    bvy *= -1;
  }

  // Paddle collisions
  if (bx - ballSize/2 < leftX + paddleW/2 &&
    by > leftY - paddleH/2 && by < leftY + paddleH/2) {
    bvx *= -1;
    bx = leftX + paddleW/2 + ballSize/2;
  }

  if (bx + ballSize/2 > rightX - paddleW/2 &&
    by > rightY - paddleH/2 && by < rightY + paddleH/2) {
    bvx *= -1;
    bx = rightX - paddleW/2 - ballSize/2;
  }

  // Scoring
  if (bx < 0) {
    rightScore++;
    resetPositions();
  }
  if (bx > width) {
    leftScore++;
    resetPositions();
  } else if (bx < 0 || bx > width || leftScore == 5 || rightScore == 5) {
    endGame();
  }

  // Paddle movement
  if (wDown) leftY -= paddleSpeed;
  if (sDown) leftY += paddleSpeed;

  if (upDown) rightY -= paddleSpeed;
  if (downDown) rightY += paddleSpeed;


  // behold paddles på skærmen
  leftY = constrain(leftY, paddleH/2, height - paddleH/2);
  rightY = constrain(rightY, paddleH/2, height - paddleH/2);
}
