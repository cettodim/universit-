public abstract class Ristorante {

    protected MetodoConsegna consegna;
    Ristorante(MetodoConsegna c) {consegna = c;}

    abstract void GestisciOrdine(String Ordine);

}
