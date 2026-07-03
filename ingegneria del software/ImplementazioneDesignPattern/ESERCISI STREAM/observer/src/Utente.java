public class Utente implements Iscritto{

    String Nome;
    Utente(String n){Nome=n;}

    @Override
    public void riceviNotifica(String NomeCanale,String titoloVideo) {
        System.out.println("Utente "+Nome+"Hai una nuova notifica: "+NomeCanale+" Ha pubblicato: "+titoloVideo);
    }


}
