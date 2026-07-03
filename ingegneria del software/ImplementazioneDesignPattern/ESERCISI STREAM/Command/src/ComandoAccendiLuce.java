public class ComandoAccendiLuce implements Comando{
    Luce l;
    ComandoAccendiLuce(Luce ll){
        l=ll;
    }
    @Override
    public void esegui(){
        l.accendi();
    }


}

