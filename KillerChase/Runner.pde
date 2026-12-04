class Runner {
  PVector position;
  PVector velocity;
  boolean isKiller;
  float handRotate;
  float handIncrease;
  
  Runner(boolean tempKiller) {
    position = new PVector(width/2, -40);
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
      position.y = 0;
    }
  }
 
  void displayPlayer(PImage runner, boolean mLeft, boolean mRight, boolean mUp, boolean mDown) {
    position.y = constrain(position.y, height/2+30.0, height/2+70.0);
    position.x = constrain(position.x, 100, width-100);
    if (mLeft == true) {
      velocity.x = -2.5;
    } 
    else if (mRight == true) {
      velocity.x = 2.5;
    } else {
      velocity.x = 0;
    }
    
    if (mUp == true) {
      velocity.y = -2.5;
    } 
    else if (mDown == true) {
      velocity.y = 2.5;
    } else {
      velocity.y = 0;
    }
    println(velocity);
    position.add(velocity);
    image(runner, position.x, position.y+handIncrease);
  }
  
  void displayKiller(int time, PImage runner, PImage runner2) {
      position.add(velocity);
      if(position.y >= 50) {
        velocity.y = 0;
      } else {
        velocity.y = 0.5;
      }
    if (time > 200) {
      image(runner2, position.x, position.y+handIncrease);
    } else {
      image(runner, position.x, position.y+handIncrease);
    }
  }
  
  
  void movingHands() {
    if (isKiller == false) {
      fill(247, 204, 141);
    }
    if (isKiller == true) {
      fill(10);
    }
    handRotate += handIncrease;
    if (handRotate >= 0.5) {
      //handRotate = .49;
      handIncrease *= -1;
    }
    if (handRotate <= -0.5) {
      //handRotate = -.49;
      handIncrease *= -1;
    }
    pushMatrix();
    translate(position.x,position.y+10);
    rotate(handRotate);
    stroke(0);
    strokeWeight(2);
    ellipse(35, 0, 15, 15);
    ellipse(-35, 0, 15, 15);
    popMatrix();
  }
  
  //void rage(float time, PImage killer) {
  //  if (time > 100) {
      
      
  //  }
  //}
  
  
  
  
  
}
