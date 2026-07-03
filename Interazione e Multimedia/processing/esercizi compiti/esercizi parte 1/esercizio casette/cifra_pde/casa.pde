class casa{
  float X,Y;
  float vx;
  casa(float x,float y, float v){X=x;Y=y;vx=v;}
  
  
  void display(){
   fill(255, 255, 0); // Giallo
    
    // Corpo della casa
    rect(X, Y, 30, 30); 
    
    // Tetto (opzionale se ci si attiene strettamente al testo, 
    // obbligatorio se si guarda la figura)
    // Vertici: basso-sinistra, alto-centro, basso-destra rispetto al tetto
    triangle(X, Y, X+15, Y-15, X+30, Y);
  }
  void move(){X+=vx;}
  
  void rimbalzo(){if(X<0||X>width-30){vx= -vx;}}
  
  void run(){
    display();
    move();
    rimbalzo();
  }




}
