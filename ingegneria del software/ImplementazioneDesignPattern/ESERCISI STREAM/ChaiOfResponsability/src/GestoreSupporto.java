public abstract class GestoreSupporto {

    protected GestoreSupporto succ;

    public GestoreSupporto SetSucc(GestoreSupporto s){
        succ=s;
        return succ;
    }
    abstract void GestoreRichiesta(int livello, String Problema);

}
