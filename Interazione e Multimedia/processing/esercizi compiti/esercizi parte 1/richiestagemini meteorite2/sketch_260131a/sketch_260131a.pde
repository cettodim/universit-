ArrayList<meteora>lista;

void setup(){
  size(400,600);
  lista= new ArrayList<meteora>();
}

void draw(){
    background(12,42,201);
    for(int i=0;i<lista.size();i++){
      meteora c=lista.get(i);
      c.run();
    }
}

void mousePressed(){
    float x=random(width);
    float y=10;
    float v=random(2,6);
      if(mouseButton==LEFT){
        lista.add(new meteora(x,y,v));
      }
      else if(mouseButton==RIGHT){
        lista.add(new meteorainfuocata(x,y,v));
      }
}
void keyPressed(){if(key=='r'||key=='R'){lista.clear();}}
