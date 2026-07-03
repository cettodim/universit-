public class StandardMessaggio extends messaggio{
    String testo;

    public StandardMessaggio(String testo, messaggioInviato m) {
        super(m);
        this.testo = testo;
    }
    public void send(){
        inv.messaggio(testo);
    }
}
