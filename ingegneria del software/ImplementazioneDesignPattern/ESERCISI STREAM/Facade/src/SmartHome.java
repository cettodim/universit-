public class SmartHome implements Facade{
    int grado=20;
    private Luci l;
    private Allarme a;
    private Climatizzatore c;
    SmartHome(Luci luce, Allarme allarme, Climatizzatore clima){
        l = luce;
        a = allarme;
        c = clima;
    }
    public void setGrado(int g){grado=g;}

    @Override
    public void incorpora() {
        l.SpegniTutto();
        a.setAllarme();
        c.setta(grado);
    }
}
