PImage im,cor;
int k;

void setup(){
  size(512,256);
  reset();
}
void draw(){
  image(im,0,0);
  image(cor,256,0);
  
}
void keyPressed(){
    if(key=='r'||key=='R'){reset();}
}
void reset(){
  im=loadImage("lena.png");
  im.resize(256,256);
  k=(int)random(10);
  cor=effettoCornice(im,k);
}
PImage effettoCornice(PImage I,int k){
      PImage out=createImage(I.width,I.height,RGB);
      
      int w=I.width;
      int h=I.height;
      for(int x=0;x<w;x++){for(int y=0;y<h;y++){
       int dest=x+y*w;
       color c=I.pixels[dest];
       float r=red(c);
       float g=green(c);
       float b=blue(c);
       if(x==y){
        out.pixels[dest]=color(255,0,0);       
       }
       else if(x < k || x >= w - k || y < k || y >= h - k){
         out.pixels[dest]=color(r-150,g-150,b-150);
       }
       else{
         out.pixels[dest]=color(g,r,b);
       }
      }}
      out.updatePixels();
      return out;
}
