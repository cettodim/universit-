class cifrotta extends cifra {
  
  cifrotta(float x, float y, float v) {
    super(x, y, v);
  }

  // Override del display: aggiunge il cerchio e cambia colore in bianco
  void display() {
    stroke(255);
    noFill();
    ellipse(X, Y, 45, 45); // Cerchio circoscritto
    
    fill(255); // Testo bianco
    textSize(32);
    textAlign(CENTER, CENTER);
    text(n, X, Y);
  }

  // Override del movimento: sale verso l'alto
  void move() {
    Y -= vy;
  }

  // Override pacman: rientra dal basso
  void pacman() {
    if (Y < 0) {
      Y = height;
      X = random(width);
    }
  }
}
