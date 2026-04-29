ArrayList<pesce>lista;

void setup(){
  size(600,400);
  lista=new ArrayList<pesce>();
 
}
void draw(){
  background(0,245,226);
  for(pesce p:lista){p.run();}
}
void mousePressed(){
float x=random(0,width-60);
float y=random(0,height-60);
float v=random(2,5);
if(mouseButton==LEFT){lista.add(new pesce(x,y,v));}
if(mouseButton==RIGHT){lista.add(new pescepalla(x,y,v));}
}
void keyPressed(){if(key=='r'||key=='R'){lista.clear();}}
