class Pathway {
  //Variables and Vectors
  PVector location;
  PVector velocity;
  PVector location2;
  float size1;
  float size2;
  int spawnTime1;
  int spawnTime2;
  int rocks;
  int boldrs;
  
  // Sets locations and times for pathway objects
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
  
  // Spawns boulders on the side at the start, then places them over and over at the bottom forever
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
      // Moves boulders upward, simulates movement
      boldLoc.sub(ig, speed);
      if(boldLoc.get(ig) < -100) {
        boldLoc.set(ig, height+95);
      }
    }
  }
  // Spawns 1 rock every 100 frames infinitely
  void setRocks(int time, FloatList rockLoc, FloatList rockPos, PImage pebl, float speed) {
    if (time > spawnTime1) {
      //Sets the rock at the bottom and moves it upward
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
