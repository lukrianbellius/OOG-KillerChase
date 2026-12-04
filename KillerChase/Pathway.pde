class Pathway {
  PVector location;
  PVector velocity;
  PVector location2;
  float size1;
  float size2;
  int spawnTime1;
  int spawnTime2;
  int rocks;
  int boldrs;
  
  
  Pathway() {
    location = new PVector(0,0);
    location2 = new PVector(width, 0);
    velocity = new PVector(0, 3);
    spawnTime1 = 100;
    spawnTime2 = 20;
    rocks = 0;
    boldrs = 0;
    pebl = loadImage("pebble.png");
  }
  
  void setBoulders(float speed, FloatList boldLoc, PImage boldr) {
    boldr.resize(500, 500);
    int place = 0;
    while (boldrs < 12) {
      boldLoc.set(boldrs, place);
      place += 100;
      boldrs++;
    }
      
    for (int ig = 0; ig < boldLoc.size(); ig++) {
      image(boldr, width, boldLoc.get(ig));
      image(boldr, 0, boldLoc.get(ig));
      boldLoc.sub(ig, speed);
      if(boldLoc.get(ig) < -100) {
        boldLoc.set(ig, height+95);
      }
    }
  }
  
  void setRocks(int time, FloatList rockLoc, FloatList rockPos, PImage pebl, float speed) {
    if (time > spawnTime1) {
      rockLoc.set(rocks, height);
      rockPos.set(rocks, random(100,width-100));
      spawnTime1 += 100;
      rocks++;
    }
    for (int ig = 0; ig < rockLoc.size(); ig++) {
      image(pebl, rockPos.get(ig), rockLoc.get(ig));
      rockLoc.sub(ig, speed);
    }
    
    
  }
  
 
}
