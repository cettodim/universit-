public abstract class Forma {

    Drawing impl;
    public Forma() {}
    public void setImplementor(Drawing imp){
        impl=imp;
    }
    public void drawLine(int a,int b, int c, int d){
        impl.drawLine(a,b,c,d);
    }
    public abstract void draw();

}
