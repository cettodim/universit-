public class UrgenteMessaggio extends messaggio{
    String testo;
    UrgenteMessaggio(String testo, messaggioInviato m){
        super(m);
        this.testo = testo;
    }
    public void send(){
        inv.messaggio(testo+"URGENTE");

    }
}
