ArrayList<smile> lista;

void setup() {
  size(500, 500);
  background(0);
  lista = new ArrayList<smile>();
}

void draw() {
  background(0); // Sfondo nero come richiesto
  
  // Ciclo su tutti gli oggetti nella lista
  for (int i = 0; i < lista.size(); i++) {
    smile s = lista.get(i);
    s.move(); // Muove l'oggetto
    s.run();  // Gestisce rimbalzo e display
  }
}

void mousePressed() {
  // Generiamo posizione randomica come richiesto dall'esercizio
  float randX = random(50, width-50); 
  float randY = random(50, height-50);
  float randV = random(2, 10); // Velocità tra 2 e 10
  
  if (mouseButton == LEFT) {
    // Tasto sinistro: crea Smile normale (Raggio 25 = Diametro 50)
    lista.add(new smile(randX, randY, 25, randV)); 
  } else if (mouseButton == RIGHT) {
    // Tasto destro: crea MegaSmile
    lista.add(new MegaSmile(randX, randY, 25, randV));
  }
}

void keyPressed() {
  // Reset con tasto 'r' o 'R'
  if (key == 'r' || key == 'R') {
    lista.clear();
    background(0);
  }
}
