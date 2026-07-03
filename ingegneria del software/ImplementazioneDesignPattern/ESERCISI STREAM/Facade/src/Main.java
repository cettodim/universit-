public class Main {
    public static void main(String[] args) {

        Luci l = new Luci();
        Allarme a = new Allarme();
        Climatizzatore  c = new Climatizzatore();

        SmartHome s= new SmartHome(l,a,c);
        s.incorpora();

    }
}
