ArrayList<ufo>lista;
void setup(){

size(500,500);
lista=new ArrayList<ufo>();

}


void draw(){
  background(0);
  for(int i=0;i<lista.size();i++){
    ufo f=lista.get(i);
    f.run();
    
  }
  
 
}

void mousePressed(){
  float x=random(width);
  float y=random(50,height-50);
  float v=random(3,7);
    if(mouseButton==LEFT){
      lista.add(new ufo(x,y,v));
    }
    else if(mouseButton==RIGHT){
      lista.add(new ufomadre(x,y,v));
    }
}
void keyPressed(){if(key=='r'||key=='R'){lista.clear();}}
