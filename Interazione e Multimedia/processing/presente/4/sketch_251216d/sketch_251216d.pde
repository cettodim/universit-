PImage I;
float r,g,b;
color c,c1;
int ar;
void setup(){
  c=color(255,255,0);
  I=loadImage();
  size(512,512);
  I.loadPixels();
  for(int i=0; i<I.width;i++)
  {
    I.pixels[pos(i,i,I.width)]=c;
  //I.set(i,i,c);
  
  }
  I.updatePixels();
  
}

void draw(){
  image(I,0,0);
  
}

int pos(int x, int y, int w){
  return x+y*w;  
}
