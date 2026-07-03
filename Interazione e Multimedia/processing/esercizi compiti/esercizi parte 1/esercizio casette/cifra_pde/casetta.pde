class casetta extends casa{
  
  casetta(float x,float y,float vx){super(x,y,vx);}
  
  void display(){
    fill(255); // Bianco
    
    // Disegna la forma base (corpo + tetto)
    rect(X, Y, 30, 30);
    triangle(X, Y, X+15, Y-15, X+30, Y);
    
    // Porta
    fill(0); // Nera (o altro colore per contrasto)
    // x, y, larghezza, altezza (richiesta 10px)
    rect(X + 10, Y + 20, 10, 10); 
}

  void move(){
      X-=vx;
  
  }


void pacman(){
    if(X<0){X=width;}

}

void run(){
    display();
    move();
    pacman();
}

}
