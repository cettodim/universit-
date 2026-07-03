// --- PAGINA 2: Crea una nuova scheda chiamata "Monitor" ---

class Monitor {
  float x, y;
  float vx;
  float w, h;
  color cSchermo, cBordo;

  Monitor(float x_in, float y_in, float v_in) {
    x = x_in;
    y = y_in;
    vx = v_in;
    
    w = 60;              // Larghezza fissa
    h = w * (9.0/16.0);  // Altezza calcolata 16:9
    
    // Colori random
    cSchermo = color(random(255), random(255), random(255));
    cBordo = color(random(255), random(255), random(255));
  }

  void run() {
    disegna();
    muovi();
    controllaUscita();
  }

  void disegna() {
    strokeWeight(5);    // Spessore bordo 5px
    stroke(cBordo);     // Colore del bordo
    fill(cSchermo);     // Colore interno
    rect(x, y, w, h);   // Unico rettangolo
  }

  // Questo metodo verrà cambiato in OldMonitor senza usare "Override" formali
  void muovi() {
    x = x + vx;
  }

  void controllaUscita() {
    // Se esce a destra, rientra a sinistra
    if (x > width) {
      x = -w; 
    }
    // Se esce a sinistra, rientra a destra
    else if (x < -w) {
      x = width;
    }
  }
}
