public class ConsegnaDomicilio implements MetodoConsegna{


    @Override
    public void effettuaConsegna(String Ordine){
        System.out.println("Un rider sta consegnando l'ordine "+Ordine+" a casa tua");
    }
}
