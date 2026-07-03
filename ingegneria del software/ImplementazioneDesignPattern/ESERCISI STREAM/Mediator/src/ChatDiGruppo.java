import java.util.ArrayList;
import java.util.List;

public class ChatDiGruppo implements Mediatore{

    List<Utente> lista= new ArrayList<>();

    void AggiungiUtente(Utente u){
        lista.add(u);
    }

    @Override
    public void InviaMessaggio(String messaggio, Utente mittente){
        for(Utente u:lista){
            if(u!=mittente){
                u.Ricevi(messaggio);
            }
        }
    }

}
