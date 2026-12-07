// For the Object Oriented Game, Killer Chase!!
//float current = 0;
import processing.sound.*;

int time = 0;
float speedMove = 8;
float reactTime = 10;
boolean isHitting;
boolean movingLeft = false;
boolean movingRight = false;
boolean movingUp = false;
boolean movingDown = false;
boolean gameOver = false;

FloatList rockLocTemp = new FloatList();
FloatList rockPosTemp = new FloatList();
FloatList boldLocTemp = new FloatList();

PImage pebl;
PImage boldr;
PImage playa;
PImage killa;
PImage killaMAD;
PImage knives;
PImage caution;
PImage dead;
int i = 0;

Pathway path;
Runner player;
Runner killer;

ArrayList<Knives> knivos = new ArrayList<Knives>();

SoundFile backgroundMusic;
SoundFile knivesStart;
SoundFile knivesSend;

void setup() {
  //For now, may change size later
  size(1280, 1024);
  path = new Pathway();
  background(147, 109, 74);
  pebl = loadImage("pebble.png");
  pebl.resize(60, 60);
  boldr = loadImage("boulder.png");
  playa = loadImage("Player1.png");
  playa.resize(120, 120);
  killa = loadImage("Killer1.png");
  killa.resize(124, 130);
  killaMAD = loadImage("KillerAngy.png");
  killaMAD.resize(125, 130);
  knives = loadImage("Knives1.png");
  knives.resize(215, 120);
  caution = loadImage("Caution.png");
  caution.resize(110, 110);
  dead = loadImage("youDed.png");
  player = new Runner(false);
  player.setPos();
  killer = new Runner(true);
  killer.setPos();

  backgroundMusic = new SoundFile(this, "iwonderwatsonTV.wav");
  // 'i wonder wats on tv' made by @ROSCATASTIC with assistance from @rknv for PWNed BY 14:00 OST
  knivesStart = new SoundFile(this, "swordStartup.mp3");
  knivesSend = new SoundFile(this, "swordSend.mp3");
  // Sound effects from Roblox
  backgroundMusic.play();
  backgroundMusic.amp(0.2);
}


void draw() {
  imageMode(CENTER);
  rectMode(CENTER);
  //image(pebl, 200, 200);
  if (gameOver == false) {
  time += 1;
  background(147, 109, 74);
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
  
  // All the knives in sequence //
  if (time >= 100) {
    knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
    knivos.get(0).place(0, reactTime);
  }
  if (time >= 250) {
    i++;
    knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
    knivos.get(1).place(1, reactTime);
  }
  if (time >= 400) {
    knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
    knivos.get(2).place(3, reactTime);
    i++;
  }
  if (time >= 550) {
    knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
    knivos.get(3).place(4, reactTime);
    i++;
  }
  //
  for (int ig = 0; ig < knivos.size(); ig++) {
    if (player.playerPosXL() + player.playerSize() > knivos.get(ig).hitBoxPosXL() && player.playerPosXL() < knivos.get(ig).hitBoxPosXL() + knivos.get(ig).hitBoxSizeW() 
    && player.playerPosYT() + player.playerSize() > knivos.get(ig).hitBoxPosYT() && player.playerPosYT() < knivos.get(ig).hitBoxPosYT() + knivos.get(ig).hitBoxSizeH()) {
     isHitting = true;
     gameOver = true;
    } 
  }
  } if (gameOver == true) {
    backgroundMusic.stop();
    
    if(isHitting == true) {
      fill(200, 0, 0);
      rect(width/2, height/2, 5000, 5000);
      image(dead, width/2, height/2);
    }
  
  }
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
