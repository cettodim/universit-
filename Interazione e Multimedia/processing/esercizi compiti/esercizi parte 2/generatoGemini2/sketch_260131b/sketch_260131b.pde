PImage img,img4;

void setup(){
  size(512,256);
  reset();
}
void draw(){
  image(img,0,0);
  image(img4,256,0);
  
}
void keyPressed(){
  if(key=='r'||key=='R'){reset();}
}
void reset(){
    img=loadImage("lena.png");
    img.resize(256,256);
    img4=quattroZone(img);
  }
  
  PImage quattroZone(PImage I) {
  PImage out = createImage(I.width, I.height, RGB);
  int w = I.width;
  int h = I.height;
  I.loadPixels();
  out.loadPixels();
  int xmeta = w / 2;
  int ymeta = h / 2;

  for (int x = 0; x < w; x++) {
    for (int y = 0; y < h; y++) {
      int loc = x + y * w;
      color c = I.pixels[loc];
      float r = red(c);
      float g = green(c);
      float b = blue(c);

      // 1. PRIORITÀ ASSOLUTA: La Croce Bianca
      // Se siamo sulla riga O sulla colonna centrale -> BIANCO
      if (x == xmeta || y == ymeta) {
        out.pixels[loc] = color(255); // Bianco puro
      }
      // 2. Alto-Sinistra -> Giallo
      else if (x < xmeta && y < ymeta) {
        out.pixels[loc] = color(r,g,0); 
      }
      // 3. Alto-Destra O Basso-Sinistra -> No Verde
      else if ((x > xmeta && y < ymeta) || (x < xmeta && y > ymeta)) {
        out.pixels[loc] = color(r, 0, b);
      }
      // 4. Basso-Destra -> Scala di Grigi (Rimane solo questo caso)
      else {
        float avg = (r + g + b) / 3; // Media corretta
        out.pixels[loc] = color(avg); // Assegno la media a tutti i canali
      }
    }
  }
  out.updatePixels();
  return out;
}
