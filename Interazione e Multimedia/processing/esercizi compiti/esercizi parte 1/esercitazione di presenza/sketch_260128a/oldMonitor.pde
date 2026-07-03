// --- PAGINA 3: Crea una nuova scheda chiamata "OldMonitor" ---

class OldMonitor extends Monitor {

  OldMonitor(float x_in, float y_in, float v_in) {
    // Chiama il costruttore del padre per impostare le basi
    super(x_in, y_in, v_in);
    
    // Ora modifico solo ciò che è diverso
    
    // 1. Ricalcolo l'altezza per fare il 4:3
    h = w * (3.0/4.0);
    
    // 2. Imposto i colori fissi
    cSchermo = color(0, 255, 0); // Verde
    cBordo = color(100);         // Grigio
  }

  // Riscrivo il metodo muovi (senza scriverci sopra @Override)
  // Processing userà questa versione per OldMonitor
  void muovi() {
    // Controllo se il mouse è sopra il rettangolo
    if (mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h) {
      // NON FACCIO NULLA. L'oggetto non aggiorna la X, quindi sta fermo.
    } 
    else {
      // Altrimenti si muove normalmente
      x = x + vx;
    }
  }
}
