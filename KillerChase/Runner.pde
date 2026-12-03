class Runner {
  PVector position;
  PVector velocity;
  boolean isKiller;
  
  Runner(boolean tempKiller) {
    position = new PVector(-100, width/2);
    velocity = new PVector(0,0);
    isKiller = tempKiller;
    
    
  }
  
  void setPos() {
    if(isKiller == false) {
      position.x = width/2;
      position.y = height/2+50.0;
    }
    if(isKiller == true) {
      velocity.y = 1;
      position.add(velocity);
      if(position.y >= 100) {
        velocity.y = 0;
      }
    }
  }
 
  void displayPlayer(PImage runner, boolean mLeft, boolean mRight) {
    if (mLeft == true) {
      velocity.x = -2;
    } 
    else if (mRight == true) {
      velocity.x = 2;
    } else {
      velocity.x = 0;
    }
    position.add(velocity);
    image(runner, position.x, position.y);
  
  }
  
  
  
  
  
  
  
  
  
}
