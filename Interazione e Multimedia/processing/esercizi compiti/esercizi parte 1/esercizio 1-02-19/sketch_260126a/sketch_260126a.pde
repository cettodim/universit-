Ball b;
HyperBall hb;

void setup() {
  size(512, 256);
  reset(); // Chiamo la mia funzione reset
}

void draw() {
  background(255);
  
  // Disegno una riga per dividere lo schermo (estetica)
  stroke(0);
  line(width/2, 0, width/2, height);
  
  // Eseguo le funzioni run delle mie palline
  b.run();
  hb.run();
}

void keyPressed() {
  // Se premo R, resetto
  if (key == 'r' || key == 'R') {
    reset();
  }
}

void reset() {
  float raggio = 40; 
  
  // --- PALLA SINISTRA ---
  // X a caso nella metà sinistra
  float x1 = random(raggio, width/2 - raggio);
  float y1 = random(raggio, height - raggio);
  
  b = new Ball(x1, y1, raggio,10);
  
  // --- PALLA DESTRA (HyperBall) ---
  // X a caso nella metà destra
  float x2 = random(width/2 + raggio, width - raggio);
  float y2 = random(raggio, height - raggio);
  
  hb = new HyperBall(x2, y2, raggio);
}
