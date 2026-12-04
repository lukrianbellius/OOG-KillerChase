// For the Object Oriented Game, Killer Chase!!
//float current = 0;
int time = 0;
float speedMove = 8;
boolean movingLeft = false;
boolean movingRight = false;
boolean movingUp = false;
boolean movingDown = false;
FloatList rockLocTemp = new FloatList();
FloatList rockPosTemp = new FloatList();
FloatList boldLocTemp = new FloatList();
PImage pebl;
PImage boldr;
PImage playa;
PImage killa;
PImage killaMAD;
Pathway path;
Runner player;
Runner killer;

void setup() {
  //For now, may change size later
  size(1280, 1024);
  path = new Pathway();
  background(147,109,74);
  pebl = loadImage("pebble.png");
  pebl.resize(40, 40);
  boldr = loadImage("boulder.png");
  playa = loadImage("Player1.png");
  playa.resize(120, 120);
  killa = loadImage("Killer1.png");
  killa.resize(124,130);
  killaMAD = loadImage("KillerAngy.png");
  killaMAD.resize(125,130);
  player = new Runner(false);
  player.setPos();
  killer = new Runner(true);
  killer.setPos();
}


void draw() {
  imageMode(CENTER);
  //image(pebl, 200, 200);
  time += 1;
  background(147,109,74);
  stroke(117, 79, 44);
  strokeWeight(6);
  line(width/2, 0, width/2, height);
  line(width/2-245, 0, width/2-245, height);
  line(width/2+245, 0, width/2+245, height);
  // Pathway rocks and boulders //
  path.setRocks(time, rockLocTemp, rockPosTemp, pebl, speedMove);
  path.setBoulders(speedMove, boldLocTemp, boldr);
  // Player and Killer, runners //
  killer.movingHands();
  killer.displayKiller(time, killa, killaMAD);
  player.movingHands();
  player.displayPlayer(playa, movingLeft, movingRight, movingUp, movingDown);
}

void keyPressed() {
  if (key == 'a') {
    movingLeft = true;
  }
  if (key == 'd') {
    movingRight = true;
  }
  if (key == 'w') {
    movingUp = true;
  }
  if (key == 's') {
    movingDown = true;
  }
}

void keyReleased() {
  if (key == 'a') {
    movingLeft = false;
  }
  if (key == 'd') {
    movingRight = false;
  }
  if (key == 'w') {
    movingUp = false;
  }
  if (key == 's') {
    movingDown = false;
  }
}
