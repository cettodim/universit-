class HyperBall extends Ball {
  
  // Variabili per il colore (float per usare random facilmente)
  float rosso = 0;
  float verde = 0;
  float blu = 255; // Default blu
  HyperBall(float x, float y, float r, float v) {
    super(x, y, r, v); // Chiama il costruttore "Completo" della mamma
  }
  HyperBall(float x, float y, float r) {
    super(x, y, r); // Chiama il costruttore di Ball
  }

  // La tua funzione per cambiare colore
  void colore() {
    // Se la distanza del mouse è minore del Raggio...
    if (dist(mouseX, mouseY, X, Y) < R) {
      rosso = random(255);
      verde = random(255);
      blu = random(255);
    }
  }

  // Riscriviamo display per usare i nostri colori
  void display() {
    fill(rosso, verde, blu);
    noStroke();
    ellipse(X, Y, R*2, R*2);
  }
  
  // Riscriviamo run per aggiungere il controllo colore
  void run() {
    colore();   // Prima controlliamo il mouse
    rimbalzo(); // Poi usiamo il rimbalzo ereditato da Ball
    move();     // Poi il movimento ereditato da Ball
    display();  // Infine disegniamo con i colori nuovi
  }
}
