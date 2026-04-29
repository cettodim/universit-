auto A1;
autoelettrica A2;

void setup(){
size(512,512);
reset();

}

void draw(){
  background(0);
  A1.run();
  A2.run();
}

void keyPressed(){
  if(key=='r'||key=='R'){
    reset();
  }
}

void reset(){
  float vel=random(2,10);
  int r1x=(int)random(0,width/3);
  int r1y=(int)random(0,height/3);
  int r2x=(int)random(256,width);
  int r2y=(int)random(256,height);
  A1=new auto(r1x,r1y,vel);
  A2=new autoelettrica(r2x,r2y,vel);
}
