class Runner {
  // Variables and Vectors
  PVector position;
  PVector velocity;
  boolean isKiller;
  float handRotate;
  float handIncrease;
  
  // Spawns each runner and decides if they are the Killer or Player
  Runner(boolean tempKiller) {
    position = new PVector(width/2, 0);
    velocity = new PVector(0,0);
    isKiller = tempKiller;
    handRotate = 0;
    handIncrease = 0.06;
    
  }
  
  //Sets the spawn position of the runners
  void setPos() {
    if(isKiller == false) {
      position.y = height/2+50.0;
    }
    if(isKiller == true) {
      position.y = -40;
    }
  }
 
 // Sets the position of the player that can move side to side
  void displayPlayer(PImage runner, PImage runner2, int time, boolean mLeft, boolean mRight, boolean mUp, boolean mDown) {
    position.y = constrain(position.y, height/2+20.0, height/2+150.0);
    position.x = constrain(position.x, 210, width-210);
    // For every direction, their respective button moves player there
    if (mLeft == true) {
      // At halfway, speed increases
      if (time >= 2950) {
        velocity.x = -9.5;
      } else {
      velocity.x = -6;
      }
    } 
    else if (mRight == true) {
      if (time >= 2950) {
        velocity.x = 9.5;
      } else {
      velocity.x = 6;
      }
    } else {
      velocity.x = 0;
    }
    
    if (mUp == true) {
      if (time >= 2950) {
        velocity.y = -9.5;
      } else {
      velocity.y = -6;
      }
    } 
    else if (mDown == true) {
      if (time >= 2950) {
        velocity.y = 9.5;
      } else {
      velocity.y = 6;
      }
    } else {
      velocity.y = 0;
    }
    position.add(velocity);
    
    // Changes sprite halfway, 'Worried'
    if (time >= 2950) {
      image(runner2, position.x, position.y+handIncrease*20);
    } else {
    image(runner, position.x, position.y+handIncrease*20);
    }
  }
  
  // Sets the position of the Killer
  void displayKiller(int time, PImage runner, PImage runner2) {
    // Spawns at the top and slowly moves down at the start
    if (time == 0) {
      position.y = 0;
    }
      position.add(velocity);
      // Stops moving at 100
      if(position.y >= 100) {
        velocity.y = 0;
      } else {
        velocity.y = 0.5;
      }
    // Changes sprite halfway, 'Enraged'
    if (time >= 2950) {
      image(runner2, position.x, position.y+handIncrease*20);
    } else {
      image(runner, position.x, position.y+handIncrease*20);
    }
  }
  
  // Rotates 2 ellipses next to the runners to simulate hands
  void movingHands() {
    if (isKiller == false) {
      fill(247, 204, 141);
    }
    if (isKiller == true) {
      fill(48);
    }
    // handRotate is either increasing up or down, depending on handIncrease
    handRotate += handIncrease;
    if (handRotate >= 0.5) {
      handIncrease *= -1;
    }
    if (handRotate <= -0.5) {
      handIncrease *= -1;
    }
    // Rotates the ellipses accord to handRotate
    pushMatrix();
    translate(position.x,position.y+10);
    rotate(handRotate);
    stroke(0);
    strokeWeight(3);
    ellipse(70, 0, 30, 30);
    ellipse(-70, 0, 30, 30);
    popMatrix();
  }
  
  // Functions for returning values to Main
  float playerPosYT() {
    return position.y-45;
  }
  float playerPosXL() {
    return position.x-45;
  }
  float playerSize() {
    return 90;
  }
  
  
  
  
}
