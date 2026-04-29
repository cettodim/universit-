class ufo{

  float X,Y,vx;
  color c;
  ufo(float x,float y,float v){
    X=x;
    Y=y;
    vx=v;
    
    c=color(150);
    
  }
  
  void display(){
      
      fill(c);
      ellipse(X,Y,60,20);
  }
  void move(){
    X+=vx;
  }
    void rimbalzo(){
      if(X>width||X<0){vx=-vx;
      c=color(random(255),random(255),random(255));  
    
}
    }
  void run(){
    display();
    move();
    rimbalzo();
  }
}
