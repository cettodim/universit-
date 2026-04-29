class Ball {
  float X, Y, R, vy;

  // --- COSTRUTTORE 1: COMPLETO (4 parametri) ---
  // Qui decidi tu la velocità passando "v"
  Ball(float x, float y, float r, float v) {
    X = x;
    Y = y;
    R = r;
    vy = v; // La velocità diventa quella che hai passato
  }

  // --- COSTRUTTORE 2: DEFAULT (3 parametri) ---
  // Qui la velocità è fissa a 5
  Ball(float x, float y, float r) {
    X = x;
    Y = y;
    R = r;
    vy = 5; // Default richiesto dalla consegna
  }

  // ... le altre funzioni (move, display, ecc.) restano uguali ...
  void display() {
    fill(255, 0, 0);
    noStroke();
    ellipse(X, Y, R*2, R*2); 
  }

  void move() { Y += vy; }

  void rimbalzo() {
    if (Y < R || Y > height - R) vy = -vy;
  }

  void run() {
    rimbalzo();
    move();
    display();
  }
}
