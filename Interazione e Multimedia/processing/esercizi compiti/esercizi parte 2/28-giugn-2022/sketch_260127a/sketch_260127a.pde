PImage I;         
PImage risultato; 

void setup() {
  size(512, 256);
  I = loadImage("lena.png"); // Ricordati di mettere il nome corretto del file
  
  if (I != null) {
    I.resize(256, 256);
    risultato = wow(I);
  }
}

void draw() {
  background(0);
  if (I != null) {
    image(I, 0, 0);
    image(risultato, 256, 0);
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    if (I != null) risultato = wow(I);
  }
}

// --- FUNZIONE CORRETTA (Senza effetto specchio) ---

PImage wow(PImage imgInput) {
  PImage out = imgInput.get();
  out.loadPixels();
  
  int meta = out.width / 2; // Calcolo la metà larghezza (es. 128)

  // FASE 1: COPIA (non specchio)
  // Sostituisco la metà sinistra con una COPIA della metà destra
  for (int y = 0; y < out.height; y++) {
    for (int x = 0; x < meta; x++) {
      
      int idxSinistra = x + y * out.width;
      
      // CORREZIONE: Prendo il pixel corrispondente nella metà destra
      // Semplicemente spostato di "meta" pixel in avanti.
      // Esempio: il pixel 0 prende il colore del pixel 128.
      int idxDestra = (x + meta) + y * out.width;
      
      out.pixels[idxSinistra] = out.pixels[idxDestra];
    }
  }
  
  // FASE 2: FILTRI COLORE (Invariata)
  float p = random(1); 
  int rigaTaglio = int(out.height * p);
  
  for (int i = 0; i < out.pixels.length; i++) {
    int y = i / out.width;
    color c = out.pixels[i];
    
    if (y < rigaTaglio) {
      // Alto: Negativo
      out.pixels[i] = color(255 - red(c), 255 - green(c), 255 - blue(c));
    } else {
      // Basso: No Blu
      out.pixels[i] = color(red(c), green(c), 0);
    }
  }
  
  out.updatePixels();
  return out;
}
