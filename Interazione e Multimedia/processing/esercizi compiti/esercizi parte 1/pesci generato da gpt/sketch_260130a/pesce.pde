class pesce{
  color p;
  float X,Y;
  float vx;
  pesce(float x,float y,float v){X=x;Y=y;vx=v;

p= color(0,0,255);}
    
  
void display(){
  
  fill(p);
  ellipse(X,Y,60,30);
  fill(p);
  triangle(X-30,Y-15,X-30,Y+15,X-20,Y);
}

void move(){X+=vx;}
void rimbalzo(){if(X>width||X<0){vx=-vx;Y=Y+random(-10,10);}}

void run(){
    display();
    move();
    rimbalzo();
}
}
