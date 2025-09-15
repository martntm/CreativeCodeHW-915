int redWidth = 150, redHeight = 150;
int redX = 0, redY = 0;
int redOffsetX = 0, redOffsetY = 0;
boolean draggingRed = false;

int blueWidth = 100, blueHeight = 125;
int blueX = 425, blueY = 225;
int blueOffsetX = 0, blueOffsetY = 0;
boolean draggingBlue = false;

int yellowWidth = 35, yellowHeight = 125;
int yellowX = 150, yellowY = 225;
int yellowOffsetX = 0, yellowOffsetY = 0;
boolean draggingYellow = false;

void setup() {
  size(500, 500);
  rectMode(CORNER);
}

void draw() {
  background(#EAEFE9);
  

  fill(#E70503); noStroke();
  rect(redX, redY, redWidth, redHeight);
  
  fill(#0300AD); noStroke();
  rect(blueX, blueY, blueWidth, blueHeight);
  
  fill(#FDDE06); noStroke();
  rect(yellowX, yellowY, yellowWidth, yellowHeight);
  
  //horizontal lines
  stroke(#050103);
  strokeWeight(7);
  line(0,150, 500, 150);
  line(0,225, 500, 225);
  line(0,350, 500, 350);
  line(150,425,500,425);
  
  //vertical lines
  stroke(#050103);
  strokeWeight(10);
  line(150,0,150,500);
  strokeWeight(7);
  line(185,0,185,500);
  strokeWeight(7);
  line(425,0,425,500);
}

void keyPressed() {
  if (keyCode == UP) {
    redWidth = 188;
  }
  if (keyCode == DOWN) {
    blueHeight = 200;
  }
  if (keyCode == RIGHT) {
    yellowHeight = 200;
  }
}


void mousePressed() {
  if (mouseX > yellowX && mouseX < yellowX + yellowWidth &&
      mouseY > yellowY && mouseY < yellowY + yellowHeight) {
    draggingYellow = true;
    yellowOffsetX = mouseX - yellowX;
    yellowOffsetY = mouseY - yellowY;
    println("start dragging yellow");
  } 
  else if (mouseX > blueX && mouseX < blueX + blueWidth &&
           mouseY > blueY && mouseY < blueY + blueHeight) {
    draggingBlue = true;
    blueOffsetX = mouseX - blueX;
    blueOffsetY = mouseY - blueY;
    println("start dragging blue");
  }
  else if (mouseX > redX && mouseX < redX + redWidth &&
           mouseY > redY && mouseY < redY + redHeight) {
    draggingRed = true;
    redOffsetX = mouseX - redX;
    redOffsetY = mouseY - redY;
    println("start dragging red");
  }
}

void mouseDragged() {
  if (draggingYellow) {
    yellowX = constrain(mouseX - yellowOffsetX, 0, width - yellowWidth);
    yellowY = constrain(mouseY - yellowOffsetY, 0, height - yellowHeight);
  }
  if (draggingBlue) {
    blueX = constrain(mouseX - blueOffsetX, 0, width - blueWidth);
    blueY = constrain(mouseY - blueOffsetY, 0, height - blueHeight);
  }
  if (draggingRed) {
    redX = constrain(mouseX - redOffsetX, 0, width - redWidth);
    redY = constrain(mouseY - redOffsetY, 0, height - redHeight);
  }
}

void mouseReleased() {
  if (draggingRed || draggingBlue || draggingYellow) println("released");
  draggingRed = draggingBlue = draggingYellow = false;
}
