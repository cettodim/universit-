PImage img,imgwow;
void setup(){
  size(512,256);
  reset();
}
void draw(){
  image(img,0,0);
  image(imgwow,256,0);
}
void keyPressed(){
  if(key=='r'||key=='R'){reset();}
}
void reset(){
  img=loadImage("lena.png");
  img.resize(256,256);
  imgwow=rev(img);
}
PImage rev(PImage I){
  PImage out=createImage(I.width,I.height,RGB);
  int w=I.width;
  int h=I.height;
  I.loadPixels();
  out.loadPixels();
  int mezzo=w/2;
  for(int x=0;x<w;x++){
  for(int y=0;y<h;y++){
    int xsource;
    if(x<mezzo){
    xsource=x+mezzo;}
    else{xsource=x-mezzo;}
  
int locsource=xsource+y*w;
  int destloc=x+y*w;
  out.pixels[destloc]=I.pixels[locsource];
}
  
}
out.updatePixels();
return out;
}
