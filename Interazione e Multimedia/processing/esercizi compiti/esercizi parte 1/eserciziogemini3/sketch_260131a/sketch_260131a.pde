ArrayList<fantasma>lista;

void setup(){

  size(600,600);
  lista=new ArrayList<fantasma>();
  
}
void draw(){
 background(0);
 
  for(int i=0;i<lista.size();i++){
    fantasma f=lista.get(i);
    f.run();
  }

}
  void mousePressed(){
    float x=random(width);
    float y=random(0,height/2);
    float v=random(2,5);
    if(mouseButton==LEFT){
      lista.add(new fantasma(x,y,v));
    }
    else if(mouseButton==RIGHT){
    lista.add(new fantasmare(x,y,v));
    }
  }
  void keyPressed(){
    if(key=='r'||key=='R'){lista.clear();}
  }
