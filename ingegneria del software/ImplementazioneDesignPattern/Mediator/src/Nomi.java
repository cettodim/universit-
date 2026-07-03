public class Nomi implements Elemento {

    private Mediator med;

    Nomi(Mediator m){
        med=m;
    }
    @Override
     public void put(String dato){
        if(dato.equals("esci")){med.stop();}
        else{
            System.out.println("NOMI ha ricevuto: \n"+dato);
        }
    }

    @Override
    public void alert() {
        System.out.println("NOMI: Ricezione Interrotta\n");
    }
}
