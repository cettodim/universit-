public class Personaggio {
    private Stato s;
    Personaggio(){
        s=new StatoNormale();
    }
    public void setStato(Stato st){
        s=st;
    }
    public void PremiSalto(){
        s.salta();
    }
    public void PremiFungo(){
        s.RaccogliFungo(this);
    }
}
