class meteorainfuocata extends meteora{
  color c;    
  
  meteorainfuocata(float x,float y,float v){super(x,y,v);
  c=color(255,0,0);
}


void display(){
    fill(c);
    ellipse(X,Y,30,30);
    line(X,Y,X-30,Y-30);
  }
  void move(){Y+=vy;}
  void pacman(){
  
    if(Y>height){Y=0;}
  }

  void run(){
    display();
    move();
    pacman();
  }

}
