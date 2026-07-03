public class Tecnico extends GestoreSupporto{

    void GestoreRichiesta(int livello, String Problema) {
        if(livello==2){
            System.out.println("\nTECNICO Ha risolto il problma:"+ Problema);
        }
        else if(succ!=null){
            succ.GestoreRichiesta(livello, Problema);
        }

    }

}
