public class OperatoreBase extends GestoreSupporto{

    @Override
    void GestoreRichiesta(int livello, String Problema) {
        if(livello==1){
            System.out.println("\nOperatore Ha risolto il problma:"+ Problema);
        }
        else if(succ!=null){
            succ.GestoreRichiesta(livello, Problema);
        }

    }
}
