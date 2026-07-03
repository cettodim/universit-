public class Orco implements Prototipo{

    private int PuntiVita;
    private String Arma;
    Orco(int p, String a){
        PuntiVita = p;
        Arma = a;
    }
    @Override
    public Prototipo clona (){
       return new Orco(PuntiVita, Arma);
    }

    public void setArma(String arma) {
        Arma = arma;
    }
    public void  getStatistiche(){
        System.out.println("Punti Vita: "+PuntiVita);
        System.out.println("Arma: "+Arma);
    }
}
