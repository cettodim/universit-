PImage img;      // Immagine originale
PImage imgWow;   // Immagine elaborata
float f;         // Fattore randomico

void setup() {
  size(512, 512);
  
  // Carica un'immagine dalla cartella "data" (rinominala se serve)
  img = loadImage("lena.png"); 
  
  // Ridimensiono l'immagine per riempire la finestra come richiesto
  img.resize(512, 512);
  
  // Calcolo iniziale
  reset();
}

void draw() {
  background(0);
  // Disegna l'immagine risultante
  if (imgWow != null) {
    image(imgWow, 0, 0);
  }
}

void keyPressed() {
  // Se premo R o r, resetto lo sketch
  if (key == 'r' || key == 'R') {
    reset();
  }
}

// Funzione di reset per ricalcolare f e l'immagine
void reset() {
  f = random(0, 2); // Random tra 0 e 2
  println("Nuovo fattore f: " + f); // Opzionale: per vedere il valore
  imgWow = wow(img);
}

// Funzione richiesta dall'esercizio
PImage wow(PImage I) {
  PImage out = createImage(I.width, I.height, RGB);
  I.loadPixels();
  out.loadPixels();
  
  int w = I.width;
  int h = I.height;
  int terzo = w / 3; // Dimensione di un terzo della larghezza
  
  for (int x = 0; x < w; x++) {
    for (int y = 0; y < h; y++) {
      
      int loc = x + y * w; // Indice pixel corrente
      
      // --- TERZO SINISTRO (0 a terzo) ---
      // Deve prendere i pixel dal Terzo Destro e DIVIDERE il rosso
      if (x < terzo) {
        int xSource = x + (2 * terzo); // Prendo dal destro
        int locSource = xSource + y * w;
        color c = I.pixels[locSource];
        
        // Rosso diviso per f
        out.pixels[loc] = color(red(c) / f, green(c), blue(c));
      }
      
      // --- TERZO DESTRO (2*terzo alla fine) ---
      // Deve prendere i pixel dal Terzo Sinistro e MOLTIPLICARE il rosso
      else if (x >= 2 * terzo) {
        int xSource = x - (2 * terzo); // Prendo dal sinistro
        int locSource = xSource + y * w;
        color c = I.pixels[locSource];
        
        // Rosso moltiplicato per f
        out.pixels[loc] = color(red(c) * f, green(c), blue(c));
      }
      
      // --- CENTRO ---
      // Rimane immutato
      else {
        out.pixels[loc] = I.pixels[loc];
      }
    }
  }
  
  out.updatePixels();
  return out;
}
