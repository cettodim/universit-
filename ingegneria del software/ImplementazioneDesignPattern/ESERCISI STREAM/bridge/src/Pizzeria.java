public class Pizzeria extends Ristorante{

    Pizzeria(MetodoConsegna c) {super(c);}

    @Override
    void GestisciOrdine(String Ordine) {
        System.out.println("Pizzeria Sta infornando :"+ Ordine);
        consegna.effettuaConsegna(Ordine);
    }
}
