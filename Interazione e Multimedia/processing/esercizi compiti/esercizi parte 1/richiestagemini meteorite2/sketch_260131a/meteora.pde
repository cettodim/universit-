class meteora{
  float X,Y;
  float vy;
  color c;
  
  meteora(float x,float y, float v){
    X=x;
    Y=y;
    vy=v;
    c=color(77,16,16);
  }
  
  void display(){
    fill(c);
    ellipse(X,Y,40,40);
  }
  void move(){Y+=vy;}
  void rimbalza(){
    if(Y>height||Y<0){vy=-vy;}
    
  }

void run(){

    display();
    move();
    rimbalza();
}
}
