public class Main {
    public static void main(String[] args) {

        ChatDiGruppo m= new ChatDiGruppo();
        Utente u= new Utente("Mario", m);
        Utente x= new Utente("Flavio", m);
        Utente y= new Utente("Robin", m);


        m.AggiungiUtente(y);
        m.AggiungiUtente(u);
        m.AggiungiUtente(x);

        u.invia("CAZZO NERO NERO");
        x.invia("CAZZO NERO MA ANCHE BIANCO");





    }
}
