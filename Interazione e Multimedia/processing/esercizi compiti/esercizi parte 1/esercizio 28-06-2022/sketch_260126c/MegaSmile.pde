class smile {
  float X, Y, R, Vx;
  
  smile(float x, float y, float r, float vx) {
    X = x;
    Y = y;
    R = r;
    Vx = vx;
  }
  
  void display() {
    // 1. Faccia Gialla
    fill(255, 255, 0); 
    stroke(0);
    strokeWeight(1);
    ellipse(X, Y, R*2, R*2);
    
    // 2. Occhi (Neri)
    fill(0);
    // Occhio sinistro (spostato a sinistra e in alto rispetto al centro)
    ellipse(X - R/2.5, Y - R/4, R/4, R/4);
    // Occhio destro (spostato a destra e in alto)
    ellipse(X + R/2.5, Y - R/4, R/4, R/4);
    
    // 3. Bocca (Arco)
    noFill(); 
    stroke(0);
    strokeWeight(2); // Bocca un po' più spessa
    // Disegna un arco che va da 45 gradi a 135 gradi (la parte bassa del cerchio)
    arc(X, Y, R*1.2, R*1.2, radians(45), radians(135));
    
    // Reset dello spessore linea per i prossimi disegni
    strokeWeight(1);
  }
  
  void move() {
    X += Vx;
  }
  
  void rimbalzo() {
    if (X < R || X > width - R) {
      Vx = -Vx;
    }
  }
  
  void run() {
    rimbalzo();
    display();
  }
}
