public class Numeri implements Elemento{

    private Mediator med;

    Numeri(Mediator m){
        med=m;
    }
    @Override
    public void put(String dato){
        if(dato.equals("0")){med.stop();}
        else{
            System.out.println("NUMERI ha ricevuto: \n"+dato);
        }
    }

    @Override
    public void alert() {
        System.out.println("NUMERI: Ricezione Interrotta\n");
    }
}
