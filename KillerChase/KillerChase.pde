// For the Object Oriented Game, Killer Chase!!
//float current = 0;
int time = 0;
float speedMove = 3;
boolean movingLeft = false;
boolean movingRight = false;
FloatList rockLocTemp = new FloatList();
FloatList rockPosTemp = new FloatList();
FloatList boldLocTemp = new FloatList();
PImage pebl;
PImage boldr;
PImage playa;
Pathway path;
Runner player;

void setup() {
  //For now, may change size later
  size(400,400);
  path = new Pathway();
  background(147,109,74);
  pebl = loadImage("pebble.png");
  pebl.resize(40, 40);
  boldr = loadImage("boulder.png");
  playa = loadImage("Player1.png");
  playa.resize(60, 60);
  player = new Runner(false);
  player.setPos();
}


void draw() {
  imageMode(CENTER);
  //image(pebl, 200, 200);
  time += 1;
  background(147,109,74);
  path.setRocks(time, rockLocTemp, rockPosTemp, pebl, speedMove);
  path.setBoulders(speedMove, boldLocTemp, boldr);
  player.displayPlayer(playa, movingLeft, movingRight);
}

void keyPressed() {
  if (key == 'a') {
    movingLeft = true;
  }
  if (key == 'd') {
    movingRight = true;
  }
}

void keyReleased() {
  if (key == 'a') {
    movingLeft = false;
  }
  if (key == 'd') {
    movingRight = false;
  }
}
