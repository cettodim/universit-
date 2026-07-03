public class ConsegnaAsporto implements MetodoConsegna{




    @Override
    public void effettuaConsegna(String Ordine){
        System.out.println("L'ordine "+Ordine+" è pronto per essere ritirato dal cliente al bancone.");

    }
}
