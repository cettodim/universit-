ArrayList<casa>lista;

void setup(){
  size(500,500);
 
lista=new ArrayList<casa>();
}

void draw(){
 background(0);
  for(int i=0; i<lista.size(); i++){
    casa c=lista.get(i);
    c.run();
  }
  
  

}
void mousePressed(){
    float randx=random(50,width-50);
    float randy=random(50,height-50);
    float randv=random(2,10);
   if(mouseButton==LEFT){
   lista.add(new casa(randx,randy,randv));}
   else if(mouseButton==RIGHT){
   lista.add(new casetta(randx,randy,randv));}
  }
  
  void keyPressed(){
  
  if(key=='r'||key=='R'){lista.clear();}}
