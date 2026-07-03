class cifra{

  float X;
  float Y;
  float vy;
  int n;
  cifra(float x,float y,float v){X=x;Y=y;vy=v;

n=(int) random(1,99);}
  
  void display(){
    fill(255,0,255);
    textSize(32);
    text(n,X,Y);  
 }
void move(){Y+=vy;}
void pacman(){
if (Y > height) {
    Y = 0; // Rientra dalla parte superiore
    X = random(width); // Opzionale: il testo suggerisce che quando ricompare ha una x randomica
  }
}
void run(){
  display();
  move();
  pacman();
}

}
