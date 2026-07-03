class pescepalla extends pesce{
color c;  
pescepalla(float x,float y,float v){super(x,y,v);
c=color(255,0,255);
}
void move(){X+=vx*2;}
void display(){

  fill(c);
  ellipse(X,Y,60,30);
  fill(c);
  triangle(X-30,Y-15,X-30,Y+15,X-20,Y);
}
void pacman(){if(X>width){X=0;}}
  
  
void run(){
  move();
  display();
  pacman();
}
}
