class auto{
  color a;
  float X,Y,vx;
  auto(float x,float y,float v){
    X=x;
    Y=y;
    vx=v;
    
    a=color(0,255,0);
    
  
  }
  void display(){
    fill(a);
    rect(X,Y,60,30);
  }
  void move(){X+=vx;}
 void pacman(){
    if(X>width){
     
      X=0;
    }
    
}
  
    void run(){
    display();
    move();
    pacman();

}

}
