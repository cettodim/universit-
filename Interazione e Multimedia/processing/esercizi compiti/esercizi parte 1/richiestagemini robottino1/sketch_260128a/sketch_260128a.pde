ArrayList<robot>lista;

void setup(){
  size(500,500);
  lista=new ArrayList <robot>();
}
void draw(){background(0);
for(int i=0;i<lista.size();i++){
  robot r=lista.get(i);
  r.run();
}
}
void mousePressed(){
  float randX=random(500);
  float randY=random(500);
  float randv=random(3,8);
if(mouseButton==LEFT){
  lista.add(new robot(randX,randY,randv));
}
else if(mouseButton==RIGHT){
  lista.add(new robotantenna(randX,randY,randv));
}


}
void keyPressed(){
  if(key=='r'||key=='R'){lista.clear();}
}
