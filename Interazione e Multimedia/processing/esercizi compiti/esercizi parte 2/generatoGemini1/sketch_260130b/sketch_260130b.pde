PImage im,fi;
void setup(){
  size(512,256);
  reset();}
  
  void draw(){
    image(im,0,0);
    image(fi,256,0);
    
  }
  
  void keyPressed(){if(key=='r'||key=='R'){reset();}}
  void reset(){
   im=loadImage("lena.png");
   im.resize(256,256);
   int n=im.height/2;
   fi=filtroMisto(im,n);
  }
  PImage filtroMisto(PImage I,int n){
    PImage out=createImage(I.width,I.height,RGB);
    int w=I.width;
    int h=I.height;
    I.loadPixels();
    out.loadPixels();
    for(int x=0;x<w;x++){for(int y=0;y<h;y++){
      int loc=x+y*w;
      color c=I.pixels[loc];
      float r=red(c);
      float g=green(c);
      float b=blue(c);
      if(x==y){
     out.pixels[loc]=color(0,255,0);       
     }
    
     else if(y<n){
        out.pixels[loc]=color(b,g,r);       
     }   
     else if(y>n){
       r=255-red(c);
       g=255-green(c);
       b=255-blue(c);
     out.pixels[loc]=color(b,g,r);       
     }
     
    
    
    }
  }
  out.updatePixels();
  return out;
  }
  
