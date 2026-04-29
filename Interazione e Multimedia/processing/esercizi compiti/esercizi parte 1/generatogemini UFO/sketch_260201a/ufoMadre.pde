class ufomadre extends ufo{
int z=1;
color c;
ufomadre(float x,float y, float v){super(x,y,v);
c=color(201,10,255);

}

void move(){X+=vx;
    if(z%2==0){Y+=5;
  z++;}
  Y-=5;
  z++;
    
}

void display(){
    fill(c);
    ellipse(X,Y,100,20);
    fill(0,255,255);
    ellipse(X+5,Y+5,5,5);
    fill(0,255,255);
    ellipse(X+10,Y+5,5,5);
    fill(0,255,255);
    ellipse(X+15,Y+5,5,5);
}
void rimbalzo(){
      if(X>width){X=0;}
      
}
void run(){
    move();
    display();
    rimbalzo();
}
}
