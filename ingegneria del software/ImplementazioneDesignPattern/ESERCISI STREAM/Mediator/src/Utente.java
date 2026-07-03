public class Utente {
    Mediatore me;
    String nome;

    Utente(String n, Mediatore m){
        nome = n;
        me=m;
    }
    public void invia(String Messaggio){
        me.InviaMessaggio(Messaggio, this);
    }
    public void Ricevi(String Messaggio){
        System.out.println(nome+ "\nMessaggio Ricevuto: "+ Messaggio);
    }
}
