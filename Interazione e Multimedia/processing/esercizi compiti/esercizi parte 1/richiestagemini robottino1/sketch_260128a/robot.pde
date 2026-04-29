class robot{
  color occh;
  color q;
  float X,Y,vx;
  robot(float x,float y, float v){X=x;Y=y;vx=v;
  
  int l=40;
  q=(100);
  occh=(255);

}
void display(){
fill(q);
rect(X,Y,40,80);

fill(occh);
rect(X+5,Y+5,5,5);
fill(occh);
rect(X+30,Y+5,5,5);
}
void move(){X+=vx;}

void rimbalzo(){if(X<0||X>width-20){vx=-vx;}

}
void run(){
  move();
  display();
  rimbalzo();

}
}
