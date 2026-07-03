public abstract class DecoratoreSpada implements Spada{
    protected Spada spada;
    public DecoratoreSpada(Spada s){
        spada=s;
    }
    @Override
    public String getDescrizione(){
        return spada.getDescrizione();
    }
    @Override
    public int getDanno(){
        return spada.getDanno();
    }
}
