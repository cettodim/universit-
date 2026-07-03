public class SpadaAvvelenata extends DecoratoreSpada{

    SpadaAvvelenata(Spada s){
        super(s);
    }
    @Override
    public String getDescrizione(){
        return spada.getDescrizione()+" \nAvvelenata";
    }
    @Override
    public int getDanno(){
        return spada.getDanno()+20;
    }


}
