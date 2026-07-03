public class Main {
    public static void main(String[] args) {

        Orco p= new Orco(100, "Cazzimma");
        p.getStatistiche();

        p.setArma("pisellino");
        Prototipo pp= p.clona();
        p.getStatistiche();
    }
}
