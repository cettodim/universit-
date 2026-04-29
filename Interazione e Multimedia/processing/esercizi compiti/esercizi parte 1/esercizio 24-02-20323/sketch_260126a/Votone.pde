class votone extends voto {
  
  votone(float x, float y) {
    super(x, y, 0); // Velocità 0
    n = (int) random(18, 31);
  }

  void display() {
    fill(255); // Bianco
    rect(X, Y, 30, 30); 

    fill(0); // Testo nero
    textAlign(CENTER, CENTER);

    // --- LOGICA MODIFICATA: NUMERO + LODE ---
    if (n > 24) {
      // Se > 24 mostriamo SIA il numero CHE la scritta LODE
      
      // 1. Disegno il numero più piccolo e spostato in alto
      textSize(14); 
      text(n, X + 15, Y + 10); 
      
      // 2. Disegno la scritta LODE sotto
      textSize(8); 
      text("LODE", X + 15, Y + 22);
      
    } else {
      // Altrimenti solo il numero grande normale
      textSize(28);
      text(n, X + 15, Y + 15);
    }
  }

  void run() {
    display();
  }
}
