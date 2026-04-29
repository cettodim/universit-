PImage im,er;

void setup(){
  size(512,256);
  reset();
  
}

void draw(){

  image(im,0,0);
  image(er,256,0);
  
}

void keyPressed(){if(key=='r'||key=='R'){reset();}}

void reset(){
  im=loadImage("lena.png");
  im.resize(256,256);
  er=effettoRadar(im);
}

PImage effettoRadar(PImage I){
PImage out=createImage(I.width,I.height,RGB);
int w=I.width;
int h=I.height;
I.loadPixels();
out.loadPixels();
int centrox=I.width/2;
int centroy=I.height/2;
for(int x=0;x<w;x++){for(int y=0;y<h;y++){
float d = dist(x, y, centrox, centroy);
int loc=x+y*w;
if(d>98&&d<102){
out.pixels[loc] = color(0, 255, 0);}
else if (d < 100) {
       // Inverti colori (Negativo)
       color c = I.pixels[loc];
       out.pixels[loc] = color(255 - red(c), 255 - green(c), 255 - blue(c));
    }
    // Fuori dal cerchio (il resto)
    else {
       // Scala di grigi scura
       color c = I.pixels[loc];
       float avg = (red(c) + green(c) + blue(c)) / 3;
       out.pixels[loc] = color(avg / 2); 
    }
}}
out.updatePixels();
return out;

}
