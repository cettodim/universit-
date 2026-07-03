public class Prodotto implements ComponenteSpedizione{

    String nome;
    double prezzo;
    Prodotto(String n, double p){
        nome=n;
        prezzo=p;
    }

    @Override
    public double getPrezzo(){
        return prezzo;
    }
    
}
