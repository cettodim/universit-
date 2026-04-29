class MegaSmile extends smile {

  MegaSmile(float x, float y, float r, float vx) {
    super(x, y, r, vx);
  }
  
  void display() {
    pushMatrix();      
    translate(X, Y);   // Sposta l'origine al centro
    scale(1.5);        // Ingrandisce tutto del 150%
    
    // 1. Faccia Bianca (come da consegna)
    fill(255);         
    stroke(0);
    strokeWeight(1);
    ellipse(0, 0, R*2, R*2); // Disegniamo a 0,0
    
    // 2. Occhi
    fill(0);
    // Usiamo coordinate relative a 0,0
    ellipse(-R/2.5, -R/4, R/4, R/4); 
    ellipse(R/2.5, -R/4, R/4, R/4);
    
    // 3. Bocca
    noFill();
    stroke(0);
    strokeWeight(2);
    arc(0, 0, R*1.2, R*1.2, radians(45), radians(135));
    strokeWeight(1);
    
    popMatrix();       
  }
  
  void move() {
    X -= Vx; // Movimento invertito
  }
  
  void rimbalzo() {
    // Effetto Pacman
    if (X < -R * 1.5) { 
      X = width + R * 1.5; 
    } else if (X > width + R * 1.5) {
      X = -R * 1.5; 
    }
  }
}
