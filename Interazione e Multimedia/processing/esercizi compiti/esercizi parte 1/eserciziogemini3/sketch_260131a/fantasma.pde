class fantasma {
   color c;
  float X,Y,vx;
  fantasma(float x,float y,float v){
    X=x;
    Y=y;
    vx=v;
    c=color(255);
  }
  void display(){
    fill(c);
    ellipse(X,Y,50,50);
    point(X+25,Y-10);
    point(X+35,Y-10);
  }
  void move(){
    X+=vx;
    
  }
  void rimbalza(){
    if(X>width||X<0){vx=-vx;
Y=Y+20;  
}
  }
  
  void run(){
    display();
    move();
    rimbalza();
  }
}
