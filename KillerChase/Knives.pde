class Knives {
  PVector location;
  PVector velocity;
  PVector acceleration;
  PImage knifePic;
  PImage cautionPic;
  float timeSpent;
  float timeIncrease;
  int sizeW;
  int sizeH;
  Knives(PImage tempKnife, PImage tempCaut) {
    location = new PVector(0,height/4);
    velocity = new PVector(0,3);
    acceleration = new PVector(0,1);
    timeSpent = 0;
    timeIncrease = 0.1;
    knifePic = tempKnife;
    cautionPic = tempCaut;
    sizeW = 230;
    sizeH = 120;
  }
  
  void place(int number, float reactTime) {
    fill(255);
    timeSpent += timeIncrease;
    if (timeSpent >= reactTime) {
      location.add(velocity);
      velocity.add(acceleration);
    }
    if (number == 0) {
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
  
  
  
  
  
  
  
