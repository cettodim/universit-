import java.util.ArrayList;

public class Scatolone implements ComponenteSpedizione{

    private ArrayList<ComponenteSpedizione> componentes=new ArrayList<>();

    public void aggiungi(ComponenteSpedizione componente){
        componentes.add(componente);
    }
    public double getPrezzo(){
        int totale=0;
        for(ComponenteSpedizione componente:componentes){
            totale+=componente.getPrezzo();
        }
        return totale;
    }
    public void rimuovi(ComponenteSpedizione componente){
        componentes.remove(componente);
    }



}
