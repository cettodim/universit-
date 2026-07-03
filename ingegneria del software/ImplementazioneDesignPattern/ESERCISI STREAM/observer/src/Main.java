public class Main {
    public static void main(String[] args) {

        Utente u=new Utente("Mario");
        CanaleYoutube c= new CanaleYoutube("Yotobi");

        c.AggiungiIscritti(u);

        c.Notify("Porno con gatto");



    }
}
