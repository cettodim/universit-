// Dichiariamo l'ArrayList che conterrà sia oggetti 'voto' che 'votone'
ArrayList<voto> listaVoti;

void setup() {
  size(500, 500); // Finestra 500x500
  
  // Inizializziamo la lista
  listaVoti = new ArrayList<voto>();
}

void draw() {
  background(0); // Sfondo nero
  
  // Ciclo for-each per scorrere tutta la lista ed eseguire run() su ogni oggetto
  for (voto v : listaVoti) {
    v.run();
  }
}

void mousePressed() {
  // Se premo il tasto SINISTRO -> Creo un oggetto 'voto'
  if (mouseButton == LEFT) {
    // Parametri: 
    // x = random tra 0 e width-30 (per non uscire dai bordi)
    // y = random tra 0 e height-30
    // v = velocità random tra 2 e 10 (come richiesto al punto A)
    float x = random(0, width - 30);
    float y = random(0, height - 30);
    float vel = random(2, 10);
    
    listaVoti.add(new voto(x, y, vel));
  }
  
  // Se premo il tasto DESTRO -> Creo un oggetto 'votone'
  else if (mouseButton == RIGHT) {
    // Parametri:
    // x, y = random
    // Non passiamo la velocità perché 'votone' la imposta a 0 nel suo costruttore
    float x = random(0, width - 30);
    float y = random(0, height - 30);
    
    listaVoti.add(new votone(x, y));
  }
}

void keyPressed() {
  // Se premo 'r' o 'R', resetto lo sketch
  if (key == 'r' || key == 'R') {
    listaVoti.clear(); // Svuota l'ArrayList cancellando tutti gli oggetti
  }
}
