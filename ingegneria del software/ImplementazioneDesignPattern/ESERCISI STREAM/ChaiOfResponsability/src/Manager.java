public class Manager extends GestoreSupporto{

    void GestoreRichiesta(int livello, String Problema) {
        if(livello==3){
            System.out.println("\nManager Ha risolto il problma:"+ Problema);
        }
        else if(succ!=null){
            succ.GestoreRichiesta(livello, Problema);
        }
        else if(succ==null){
            System.out.println("Nessuno può risolvere il problema\n");
        }

    }

}
