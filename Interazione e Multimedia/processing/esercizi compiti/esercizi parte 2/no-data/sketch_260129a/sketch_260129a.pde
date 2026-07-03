PImage img, imgwow;

void setup() {
  size(512, 256);
  reset();
}

void draw() {
  // Disegna l'immagine originale a sinistra
  image(img, 0, 0);
  // Disegna l'immagine modificata a destra
  image(imgwow, 256, 0);
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    reset();
  }
}

void reset() {
  // Assicurati di avere un'immagine chiamata "lena.png" nella cartella data dello sketch
  img = loadImage("lena.png"); 
  
  // Se l'immagine non esiste, crea un'immagine placeholder per evitare errori
 
    img.resize(256, 256);
  
  
  int n = (int)random(100);
  println("Percentuale estratta: " + n + "%"); // Utile per debug
  imgwow = wow(img, n);
}

PImage wow(PImage I, int n) {
  PImage out = createImage(I.width, I.height, RGB);

  int w = I.width;
  int h = I.height;

  I.loadPixels();
  out.loadPixels();

  int mezzo = w / 2;
  // Calcoliamo l'altezza limite in base alla percentuale n
  // Esempio: se n=30, sogliaY sarà al 30% dell'altezza
  int sogliaY = (h * n) / 100; 

  for (int x = 0; x < w; x++) {
    for (int y = 0; y < h; y++) {
      
      // --- PARTE 1: Scambio Metà Sinistra con Destra ---
      int xsource;
      
      if (x < mezzo) {
        // Se sono nella metà sinistra, prendo il pixel dalla metà destra
        xsource = x + mezzo;
      } else {
        // Se sono nella metà destra, prendo il pixel dalla metà sinistra
        xsource = x - mezzo;
      }

      // Calcolo gli indici nell'array dei pixel
      int locSource = xsource + y * w; // Indice da dove PRENDO il colore
      int locDest = x + y * w;         // Indice dove METTO il colore

      // Estraggo i componenti RGB del pixel sorgente
      color c = I.pixels[locSource];
      float r = red(c);
      float g = green(c);
      float b = blue(c);

      // --- PARTE 2: Inversione Colori ---
      if (y < sogliaY) {
        // Parte superiore (percentuale n): inverto Rosso e Blu
        out.pixels[locDest] = color(b, g, r);
      } else {
        // Parte restante (inferiore): inverto Verde e Blu
        out.pixels[locDest] = color(r, b, g);
      }
      
    }
  }
  
  out.updatePixels(); // Fondamentale per salvare le modifiche
  return out;
}
