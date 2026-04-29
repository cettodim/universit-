// --- PAGINA 1: Nome del tuo sketch (es. EsameMonitor) ---

Monitor m1;      // Oggetto per la metà superiore
OldMonitor m2;   // Oggetto per la metà inferiore

void setup() {
  size(512, 512);
  reset(); // Inizializza tutto
}

void draw() {
  background(255); // Sfondo bianco
  
  // Faccio muovere e disegnare i due monitor
  m1.run();
  m2.run();
}

void keyPressed() {
  // Se premo 'r' o l'apostrofo, resetto
  if (key == 'r' || key == 'R' || key == '\'') {
    reset();
  }
}

void reset() {
  // 1. Calcolo una velocità random diversa da 0
  float vel = 0;
  while (vel == 0) {
    vel = random(-5, 5);
  }

  // 2. Creo il Monitor normale (in alto a sinistra)
  // Posizione: x=10, y=10. Velocità: vel
  m1 = new Monitor(10, 10, vel);

  // 3. Creo il OldMonitor (in basso a sinistra)
  // Posizione: x=10, y=400 (scelto a occhio per stare in basso). 
  // Velocità: -vel (opposta al primo)
  m2 = new OldMonitor(10, 400, -vel);
}
