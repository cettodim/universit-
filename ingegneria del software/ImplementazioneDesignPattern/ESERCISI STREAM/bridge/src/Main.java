public class Main {

    public static void main(String[] args) {

        MetodoConsegna consegna = new ConsegnaDomicilio();
        Ristorante pizzeria = new Pizzeria(consegna);

        pizzeria.GestisciOrdine("Puzza");

    }

}
