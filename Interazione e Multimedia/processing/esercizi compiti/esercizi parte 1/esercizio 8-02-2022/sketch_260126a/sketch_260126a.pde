ArrayList<cifra> lista;

void setup() {
  size(500, 500);
  lista = new ArrayList<cifra>();
}

void draw() {
  background(0);
  // Iteriamo la lista per aggiornare e mostrare ogni oggetto
  for (int i = 0; i < lista.size(); i++) {
    cifra c = lista.get(i);
    c.run();
  }
}

// GESTIONE TASTIERA: viene chiamata automaticamente quando premi un tasto
void keyPressed() {
  float X = random(width);
  float vy = random(2, 10);

  // Controlliamo se il tasto premuto è un numero tra '0' e '4'
  if (key >= '0' && key <= '4') {
    // Parte dall'alto (Y=0)
    lista.add(new cifra(X, 0, vy));
  } 
  // Altrimenti se è tra '5' e '9'
  else if (key >= '5' && key <= '9') {
    // Parte dal basso (Y=height)
    lista.add(new cifrotta(X, height, vy));
  }
}

// GESTIONE MOUSE: resetta lo sketch con il tasto destro
void mousePressed() {
  if (mouseButton == RIGHT) {
    lista.clear();
  }
}
