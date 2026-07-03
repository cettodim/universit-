public class Biglietto {
    private String codice = "XYZ";
    private int prezzo= 100;

    private StatoBiglietto stato=new Disponibile();

    public void Mostra(){
        System.out.println("Codice: \n"+codice);
        System.out.println("Prezzo: \n"+prezzo);
        stato.mostra();
    }
    public void prenota(String nome){
        stato=stato.intesta(nome);
    }
    public void cancella(){
        stato=stato.cancella();
    }
    public void compra(){
        stato=stato.paga();
    }
}
