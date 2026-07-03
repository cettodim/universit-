PImage I;
float r,g,b;
color c,c1;
int ar;
void setup(){
  c=color(255,255,0);
  I=loadImage();
  size(512,512);
  for(int i=0; i<I.width;i++)
  {
  I.set(i,i,c);
  
  }
  
}

void draw(){
  image(I,0,0);
  
}
