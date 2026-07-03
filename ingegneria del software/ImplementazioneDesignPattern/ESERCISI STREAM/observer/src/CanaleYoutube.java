import java.util.ArrayList;
import java.util.List;

public class CanaleYoutube {
    String nomeCanale;
    List<Iscritto> listaIscritti= new ArrayList<>();

    CanaleYoutube(String n){
        nomeCanale=n;
    }

    public void AggiungiIscritti(Iscritto is){
        listaIscritti.add(is);
    }
    public void RimuoviIscritti(Iscritto is){
        listaIscritti.add(is);
    }
    public void Notify(String titoloVideo){
        for(Iscritto Is:listaIscritti){
            Is.riceviNotifica(nomeCanale,titoloVideo);
        }
    }

}
