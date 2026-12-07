class Runner {
  PVector position;
  PVector velocity;
  boolean isKiller;
  float handRotate;
  float handIncrease;
  
  Runner(boolean tempKiller) {
    position = new PVector(width/2, 0);
    velocity = new PVector(0,0);
    isKiller = tempKiller;
    handRotate = 0;
    handIncrease = 0.06;
    
  }
  
  void setPos() {
    if(isKiller == false) {
      position.y = height/2+50.0;
    }
    if(isKiller == true) {
      position.y = -40;
    }
  }
 
  void displayPlayer(PImage runner, PImage runner2, int time, boolean mLeft, boolean mRight, boolean mUp, boolean mDown) {
    position.y = constrain(position.y, height/2+20.0, height/2+150.0);
    position.x = constrain(position.x, 210, width-210);
    if (mLeft == true) {
      if (time >= 2950) {
        velocity.x = -8.5;
      } else {
      velocity.x = -5.5;
      }
    } 
    else if (mRight == true) {
      if (time >= 2950) {
        velocity.x = 8.5;
      } else {
      velocity.x = 5.5;
      }
    } else {
      velocity.x = 0;
    }
    
    if (mUp == true) {
      if (time >= 2950) {
        velocity.y = -8.5;
      } else {
      velocity.y = -5.5;
      }
    } 
    else if (mDown == true) {
      if (time >= 2950) {
        velocity.y = 8.5;
      } else {
      velocity.y = 5.5;
      }
    } else {
      velocity.y = 0;
    }
    position.add(velocity);
    //rect(position.x,position.y+handIncrease*20, 120, 120)
    if (time >= 2950) {
      image(runner2, position.x, position.y+handIncrease*20);
    } else {
    image(runner, position.x, position.y+handIncrease*20);
    }
  }
  
  void displayKiller(int time, PImage runner, PImage runner2) {
      position.add(velocity);
      if(position.y >= 100) {
        velocity.y = 0;
      } else {
        velocity.y = 0.5;
      }
    if (time >= 2950) {
      image(runner2, position.x, position.y+handIncrease*20);
    } else {
      image(runner, position.x, position.y+handIncrease*20);
    }
  }
  
  
  void movingHands() {
    if (isKiller == false) {
      fill(247, 204, 141);
    }
    if (isKiller == true) {
      fill(48);
    }
    handRotate += handIncrease;
    if (handRotate >= 0.5) {
      handIncrease *= -1;
    }
    if (handRotate <= -0.5) {
      handIncrease *= -1;
    }
    pushMatrix();
    translate(position.x,position.y+10);
    rotate(handRotate);
    stroke(0);
    strokeWeight(3);
    ellipse(70, 0, 30, 30);
    ellipse(-70, 0, 30, 30);
    popMatrix();
  }
  
  float playerPosYT() {
    return position.y-50;
  }
  float playerPosXL() {
    return position.x-50;
  }
  float playerSize() {
    return 100;
  }
  
  
  
  
}
