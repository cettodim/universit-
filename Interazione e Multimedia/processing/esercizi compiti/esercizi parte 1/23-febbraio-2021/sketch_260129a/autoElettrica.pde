class autoelettrica extends auto{
  int n=2;
  
  autoelettrica(float x,float y,float v){super(x,y,v);
  a=color(random(255));
  
}
  void move(){
    X=X+(vx/2);
  }
 void display(){
    fill(a);
    rect(X,Y,60,30);
    if(n%2==0){
      fill(255,255,0);
      triangle(X + 15, Y, X + 45, Y, X + 30, Y - 20);
    }
    
  }
  
void pacman(){
    if(X>width){
      n++;
      X=0;
    }
    
}
void run(){
    move();
    display();
    pacman();
}
}
