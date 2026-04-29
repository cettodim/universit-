class fantasmare extends fantasma{
  color c;
  
  fantasmare(float x,float y,float v){
    super(x,y,v);
    c=color(255,255,0);
  }
  
  void display(){
    fill(c);
    ellipse(X,Y,50,50);
    point(X+25,Y-10);
    point(X+35,Y-10);
    triangle(X+30,Y-30,X+15,Y+15,X,Y);
  }
  void move(){
      X+=(vx*2);
  }
  
  void rimbalzo(){
    if(X>width||X<0){X=width/2;
    vx=-vx;  
}
  }
  
  void run(){
    display();
    move();
    rimbalzo();
  }
}
