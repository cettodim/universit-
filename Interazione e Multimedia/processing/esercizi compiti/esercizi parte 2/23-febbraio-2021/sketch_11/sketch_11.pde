PImage im,imrev,med;
int n;
void setup(){
  size(768,256);
  reset();
}
void draw(){
  image(im,0,0);
  image(imrev,256,0);
  image(med,512,0);
  
}

void keyPressed(){if(key=='r'||key=='R'){reset();}}

void reset(){
  im=loadImage("lena.png");
  im.filter(GRAY);
  im.resize(256,256);
  n=(int)random(5,15);
  imrev=rev(im);
  med=med(im,n);
  
  
}
PImage rev(PImage I){
  PImage out=createImage(I.width,I.height,RGB);
  int w=I.width;
  int h=I.height;
  I.loadPixels();
  out.loadPixels();
  int mezzo=w/2;
  for(int x=0;x<w;x++){for(int y=0;y<h;y++){
  int xsource;
  if(x<mezzo){xsource=x+mezzo;}
  else{xsource=x-mezzo;}
  int locsource=xsource+y*w;
  int locdest=x+y*w;
  
  out.pixels[locdest]=I.pixels[locsource];
  if (x == y) {
  out.pixels[locdest] = color(255, 255, 0); // Colore Giallo sulla diagonale
}
  
  }}
  out.updatePixels();
  return out;
}

PImage med(PImage I, int n) {
  PImage out = createImage(I.width, I.height, RGB);
  I.loadPixels();
  out.loadPixels();
  
  int w = I.width;
  int h = I.height;
  // Array temporaneo per salvare i valori della finestra
  float[] finestra = new float[n * n]; 

  for (int x = 0; x < w; x++) {
    for (int y = 0; y < h; y++) {
      int count = 0;
      
      // Ciclo interno per scorrere la finestra n*n attorno al pixel (x,y)
      for (int dx = 0; dx < n; dx++) {
        for (int dy = 0; dy < n; dy++) {
          // Calcolo le coordinate del vicino, usando constrain per non uscire dai bordi
          int nx = constrain(x + dx - n/2, 0, w - 1);
          int ny = constrain(y + dy - n/2, 0, h - 1);
          
          // Leggo la luminosità (essendo scala di grigi R=G=B)
          finestra[count] = brightness(I.pixels[ny * w + nx]);
          count++;
        }
      }
      
      // Ordino l'array dei valori vicini
      finestra = sort(finestra);
      // Prendo il valore che sta esattamente a metà
      float valoreMediano = finestra[finestra.length / 2];
      
      // Assegno il colore grigio corrispondente
      out.pixels[y * w + x] = color(valoreMediano);
    }
  }
  
  out.updatePixels();
  return out;
}
