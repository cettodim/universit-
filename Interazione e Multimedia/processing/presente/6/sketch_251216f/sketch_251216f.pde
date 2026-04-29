PImage Im, ImN, ImG, ImL;


void setup(){
    Im=loadImage();
    Im.resize(256,256);
    size(512,512);
    image(Im,0,0);
    
    
    ImN=negativo(Im);
    image(ImN,256,0);
    
    
}


PImage negativo(PImage I){
  
  PImage R=I.copy();
  float r,g,b;
  R.loadPixels();
  for(int y=0; i<R.pixels.length;i++){
  r=255-red(R.pixels[i]);
  g=255-green(R.pixels[i]);
  b=255-blue(R.pixels[i]);
  
  R.pixels[i]=color

}
  return R;
}
void draw(){}
