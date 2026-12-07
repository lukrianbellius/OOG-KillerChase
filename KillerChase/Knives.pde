class Knives {
  // Variables, Vectors, and Images
  PVector location;
  PVector velocity;
  PVector acceleration;
  PImage knifePic;
  PImage cautionPic;
  SoundFile kniveStart;
  SoundFile kniveSend;
  float timeSpent;
  float timeIncrease;
  int sizeW;
  int sizeH;
  boolean startupIsPlaying;
  boolean sendIsPlaying;
  
  // Most knives values are preset, so that they can be easily used hundreds of times
  Knives(PImage tempKnife, PImage tempCaut, SoundFile tempStart, SoundFile tempSend) {
    location = new PVector(0,height/4);
    velocity = new PVector(0,3);
    acceleration = new PVector(0,1);
    timeSpent = 0;
    timeIncrease = 0.1;
    knifePic = tempKnife;
    cautionPic = tempCaut;
    kniveStart = tempStart;
    kniveSend = tempSend;
    sizeW = 230;
    sizeH = 120;
    startupIsPlaying = false;
    sendIsPlaying = false;
  }
  
  // Places knife in a specific position and launches them after a set period of time
  void place(int number, float reactTime) {
    fill(255);
    timeSpent += timeIncrease;
    // Startup SFX
    if (startupIsPlaying == false) {
      kniveStart.play(1.0, 0.5);
    }
    startupIsPlaying = true;
    if (timeSpent >= reactTime) {
      location.add(velocity);
      velocity.add(acceleration);
      // Send SFX
      if (sendIsPlaying == false) {
        kniveSend.play(0.75, 0.5);
      }
      sendIsPlaying = true;
    }
    // number decides which lane the knives are in
    if (number == 0) {
       // Spawns knives and Hitbox
      location.x = width/2-122.5;
      if(timeSpent < reactTime) {
      fill(237, 72, 57, 125);
      noStroke();
      rect(location.x, height/2, sizeW+10, height);
      image(cautionPic, location.x, location.y+175);
      }
    }

    else if (number == 1) {
      location.x = width/2-368;
    }
    else if (number == 2) {
      location.x = width/2-122.5;
    }
    else if (number == 3) {
      location.x = width/2+122.5;
    }
    else if (number == 4) {
      location.x = width/2+368;
    }
    
    if (location.y < height+200) {
    image(knifePic, location.x, location.y);
    }
  }
    
  // Functions for returning values to Main
  float hitBoxPosYT() {
    return location.y-sizeH/2;
  }
  float hitBoxPosXL() {
    return location.x-sizeW/2;
  }
  
  float hitBoxSizeW() {
    return sizeW;
  }
  float hitBoxSizeH() {
    return sizeH;
  }
    
    
    
    
    
    
}
  
  
  
  
  
  
  
