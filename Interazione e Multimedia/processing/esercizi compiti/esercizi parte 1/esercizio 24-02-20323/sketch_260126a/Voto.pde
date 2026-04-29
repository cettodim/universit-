class voto {
  float X, Y, vx;
  int n; // Variabile aggiunta per memorizzare il numero del voto

  // Il costruttore riceve posizione e velocità dal Main (come hai chiesto)
  voto(float x, float y, float v) {
    X = x;
    Y = y;
    vx = v;
    
    // Il valore del voto (18-30) lo generiamo qui perché nasce con l'oggetto
    n = (int) random(18, 31); 
  }

  void display() {
    // Disegno il quadrato (come avevi fatto tu)
    fill(255, 255, 0); // Giallo
    rect(X, Y, 30, 30); // Lato 30px

    // --- AGGIUNTA PER IL PUNTO A (TESTO) ---
    fill(0);               // Colore testo nero
    textSize(28);          // Dimensione 28px
    textAlign(CENTER, CENTER); // Allineamento centrato orizzontale e verticale
    
    // Disegno il numero al centro del quadrato
    // (X+15, Y+15) è il centro esatto del quadrato 30x30
    text(n, X + 15, Y + 15); 
  }

  void move() {
    X += vx;
  }

  void rimbalzo() {
    // MODIFICA: Ho corretto i bordi per essere precisi col quadrato di 30px
    // Sinistra: X < 0
    // Destra: X > width - 30 (perché il rect è disegnato dall'angolo in alto a sx)
    if (X < 0 || X > width - 30) {
      vx = -vx;
    }
  }

  void run() {
    display();
    rimbalzo();
    move();
  }
}
