// For the Object Oriented Game, Killer Chase!!

// HEADPHONES RECOMMENDED!! (Unless you wanna blast music and sfx into the room)
// WASD to move, arcade controls and resolution

//float current = 0;
import processing.sound.*;

int time = 0;
float speedMove = 8;
float reactTime = 7.5;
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
PImage playaWORRY;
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
  playaWORRY = loadImage("PlayerWorry.png");
  playaWORRY.resize(120,120);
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
  
  backgroundMusic.play();
  backgroundMusic.amp(0.4);
  
  knivesStart = new SoundFile(this, "swordStartup.mp3");
  knivesSend = new SoundFile(this, "swordSend.mp3");
  // Sound effects from Roblox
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
  player.displayPlayer(playa, playaWORRY, time, movingLeft, movingRight, movingUp, movingDown);
  
  // All the knives in sequence //
  if (time >= 150) {
    knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
    knivos.get(0).place(0, reactTime);
  }
    if (time >= 300) {
    knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
    knivos.get(1).place(3, reactTime);
  }
    if (time >= 450) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(2).place(1, reactTime);
  }
    if (time >= 485) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(3).place(4, reactTime);
  }
    if (time >= 600) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(4).place(2, reactTime);
      knivos.get(5).place(3, reactTime);
  }
    if (time >= 750) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(6).place(1, reactTime);
      knivos.get(7).place(2, reactTime);
  }
    if (time >= 900) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(8).place(2, reactTime);
  }
    if (time >= 935) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(9).place(1, reactTime);
  }
    if (time >= 970) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(10).place(4, reactTime);
  }
    if (time >= 1050) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(11).place(3, reactTime);
      knivos.get(12).place(4, reactTime);
  }    
    if (time >= 1200) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(13).place(1, reactTime);
      knivos.get(14).place(2, reactTime);
  }    
    if (time >= 1235) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(15).place(4, reactTime);
  }    
    if (time >= 1300) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(16).place(2, reactTime);
  }    
    if (time >= 1335) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(17).place(1, reactTime);
  }   
    if (time >= 1450) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(18).place(3, reactTime);
  }  
    if (time >= 1485) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(19).place(4, reactTime);
  }  
    if (time >= 1520) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(20).place(2, reactTime);
  }  
    if (time >= 1555) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(21).place(1, reactTime);
  }  
    if (time >= 1650) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(22).place(1, reactTime);
      knivos.get(23).place(4, reactTime);
  }  
    if (time >= 1800) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(24).place(2, reactTime);
      knivos.get(25).place(3, reactTime);
  }  
    if (time >= 1950) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(26).place(3, reactTime);
      knivos.get(27).place(4, reactTime);
  }  
    if (time >= 2100) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(28).place(1, reactTime);
      knivos.get(29).place(2, reactTime);
  }  
    if (time >= 2160) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(30).place(3, reactTime);
  }  
    if (time >= 2350) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(31).place(2, reactTime);
      knivos.get(32).place(3, reactTime);
  }  
    if (time >= 2400) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(33).place(4, reactTime);
  }  
    if (time >= 2500) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(34).place(2, reactTime);
      knivos.get(35).place(3, reactTime);
  }  
    if (time >= 2550) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(36).place(1, reactTime);
  }  
    if (time >= 2650) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(37).place(1, reactTime);
      knivos.get(38).place(4, reactTime);
  }  
    if (time >= 2700) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(39).place(2, reactTime);
      knivos.get(40).place(3, reactTime);
  }  
    if (time >= 2800) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(41).place(2, reactTime);
  }  
    if (time >= 2850) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(42).place(4, reactTime);
  }  
    if (time >= 2980) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(43).place(1, reactTime);
  }  
    if (time >= 3020) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(44).place(3, reactTime);
  }  
    if (time >= 3060) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(45).place(2, reactTime);
  }  
    if (time >= 3100) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(46).place(4, reactTime);
  }  
    if (time >= 3140) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(47).place(3, reactTime);
  }  
    if (time >= 3180) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(48).place(2, reactTime);
  }  
    if (time >= 3220) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(49).place(1, reactTime);
  }  
    if (time >= 3260) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(50).place(3, reactTime);
  }  
    if (time >= 3300) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(51).place(4, reactTime);
  }  
    if (time >= 3340) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(52).place(3, reactTime);
      knivos.get(53).place(4, reactTime);
  }  
    if (time >= 3380) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(54).place(1, reactTime);
      knivos.get(55).place(2, reactTime);
  }  
    if (time >= 3420) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(56).place(4, reactTime);
  }  
    if (time >= 3460) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(57).place(2, reactTime);
  }  
    if (time >= 3500) {
      knivos.add(new Knives(knives, caution, knivesStart, knivesSend));
      knivos.get(58).place(3, reactTime);
  }  
  
  
    if(time >= 2950) {
      fill(230, 0, 0, 75);
      rect(width/2, height/2, width, height);
      speedMove = 12;
      reactTime = 2.5;

 }
}

  //
  for (int ig = 0; ig < knivos.size(); ig++) {
    if (player.playerPosXL() + player.playerSize() > knivos.get(ig).hitBoxPosXL() && player.playerPosXL() < knivos.get(ig).hitBoxPosXL() + knivos.get(ig).hitBoxSizeW() 
    && player.playerPosYT() + player.playerSize() > knivos.get(ig).hitBoxPosYT() && player.playerPosYT() < knivos.get(ig).hitBoxPosYT() + knivos.get(ig).hitBoxSizeH()) {
     isHitting = true;
     gameOver = true;
    } 
  }
    if (gameOver == true) {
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
