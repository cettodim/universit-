import java.util.ArrayList;
import java.util.List;

public class PartitaCalcio implements SoggettoPartita{

   String punteggio;
    List<Osservatore>g=new ArrayList<Osservatore>();
    @Override
    public void AggiungiOsservatore(Osservatore o) {
        g.add(o);
    }

    @Override
    public void RimuoviOsservatore(Osservatore o) {
        g.remove(o);
    }
    public void segnaGol(String squadra){

        notifyOsservatori(squadra);
    }

    @Override
    public void notifyOsservatori(String squadra) {
        for(Osservatore osservatore:g){
            osservatore.notifyoss(squadra);
        }
    }
}
