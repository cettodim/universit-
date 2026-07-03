public class SpadaInfuocata extends DecoratoreSpada{

    SpadaInfuocata(Spada s){
        super(s);
    }
    @Override
    public String getDescrizione(){
        return spada.getDescrizione()+" Infuocata";
    }
    @Override
    public int getDanno(){
        return spada.getDanno()+10;
    }
    

}
