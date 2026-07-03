public class RegistroIncassi implements Registro{

    private static Registro registro;
    private double incassi;
    private RegistroIncassi(){};


     public static Registro getIstance(){
        if (registro!=null){return registro;}
        return registro = new RegistroIncassi();

    }

    @Override
    public void aggiungiIncasso(double p){
        incassi +=p;
    }

    @Override
    public double getTotale(){
        return incassi;
    }




}
