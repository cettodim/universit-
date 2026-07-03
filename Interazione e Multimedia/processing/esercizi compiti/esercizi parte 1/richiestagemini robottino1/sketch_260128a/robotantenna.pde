class robotantenna extends robot{
  color ante;
  robotantenna(float x,float y,float v){super(x,y,v);
  ante=color(0,255,0);
  q=color(255,0,0);
}
  void display(){
fill(q);
rect(X,Y,40,80);

fill(occh);
rect(X+5,Y+5,5,5);
fill(occh);
rect(X+30,Y+5,5,5);
}
void move(){X+=(vx/2);}
void rimbalzo(){
  if(X>width){X=0;}
 
}
}
