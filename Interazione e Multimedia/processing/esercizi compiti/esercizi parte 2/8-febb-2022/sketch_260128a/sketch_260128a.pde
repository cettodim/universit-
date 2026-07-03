// Variabili globali per memorizzare le 3 immagini e il valore n
PImage imgOriginale;
PImage imgWow;
PImage imgMas;
int n;

void setup() {
  size(768, 256); // Finestra larga 768 (256*3) e alta 256
  elabora(); // Eseguiamo le operazioni all'avvio
}

void draw() {
  background(0);
  
  // Se le immagini sono pronte, le disegniamo
  if (imgOriginale != null) {
    // 1. Immagine originale a sinistra
    image(imgOriginale, 0, 0);
    
    // 2. Immagine 'wow' al centro
    image(imgWow, 256, 0);
    
    // 3. Immagine 'mas' a destra
    image(imgMas, 512, 0);
  }
}

// Funzione richiamata all'avvio e alla pressione di 'R'
void elabora() {
  // Carica un'immagine (assicurati di avere un file "immagine.jpg" nella cartella data)
  imgOriginale = loadImage("lena.png"); 
  
  // Se l'immagine non esiste, mettiamo uno sfondo grigio per non far crashare (opzionale)
  if (imgOriginale == null) { println("Immagine non trovata!"); return; }

  // Conversione a scala di grigi e ridimensionamento come richiesto
  imgOriginale.filter(GRAY);
  imgOriginale.resize(256, 256);

  // Genera n casuale tra 5 e 15 (16 è esclusivo)
  n = int(random(5, 16));
  println("Valore di n: " + n);

  // Applica la funzione wow (punto c)
  imgWow = wow(imgOriginale);

  // Applica la funzione mas (punto d) sull'output di wow
  imgMas = mas(imgWow, n);
}

void keyPressed() {
  // Reset alla pressione di 'r' o 'R'
  if (key == 'r' || key == 'R') {
    elabora();
  }
}

// --- PUNTO C: Funzione wow ---
PImage wow(PImage I) {
  PImage out = createImage(I.width, I.height, RGB);
  int w = I.width;
  int h = I.height;
  int metaH = h / 2;
  int metaW = w / 2;

  // 1. Scambio metà inferiore con superiore
  for (int x = 0; x < w; x++) {
    for (int y = 0; y < metaH; y++) {
      // Prendo il pixel della metà superiore
      color sopra = I.get(x, y);
      // Prendo il pixel della metà inferiore (corrispondente)
      color sotto = I.get(x, y + metaH);
      
      // Scrivo invertendo le posizioni
      out.set(x, y, sotto);           // Sotto va sopra
      out.set(x, y + metaH, sopra);   // Sopra va sotto
    }
  }

  // 2. Diagonale bianca dal centro all'angolo in basso a destra
  // Si parte dal centro (metaW, metaH) fino alla fine (w, h)
  for (int i = 0; i < metaW; i++) {
    // Essendo 256x256 quadrata, x e y crescono uguali
    out.set(metaW + i, metaH + i, color(255)); 
  }

  return out;
}

// --- PUNTO D: Funzione mas (Operatore Massimo) ---
PImage mas(PImage I, int n) {
  PImage out = createImage(I.width, I.height, RGB);
  int raggio = n / 2; // Metà della finestra (es. se n=5, raggio=2)

  // Scorro tutti i pixel dell'immagine
  for (int x = 0; x < I.width; x++) {
    for (int y = 0; y < I.height; y++) {
      
      float maxVal = -1; // Valore massimo trovato
      
      // Scorro la finestrella n x n attorno al pixel (x,y)
      for (int kx = -raggio; kx <= raggio; kx++) {
        for (int ky = -raggio; ky <= raggio; ky++) {
          
          // Prendo il colore del vicino
          // Processing restituisce 0 (nero) se usciamo dai bordi con get(), che va bene qui
          color c = I.get(x + kx, y + ky);
          
          // Controllo la luminosità
          float val = brightness(c);
          
          // Cerco il massimo
          if (val > maxVal) {
            maxVal = val;
          }
        }
      }
      // Imposto il pixel risultato col valore massimo trovato (bianco/grigio chiaro)
      out.set(x, y, color(maxVal));
    }
  }
  return out;
}
