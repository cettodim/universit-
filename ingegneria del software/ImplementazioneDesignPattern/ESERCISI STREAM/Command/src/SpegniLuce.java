public class SpegniLuce implements Comando{
    Luce l;
    SpegniLuce(Luce ll){
        l=ll;
    }
    @Override
    public void esegui(){
        l.Spegni();
    }
}
