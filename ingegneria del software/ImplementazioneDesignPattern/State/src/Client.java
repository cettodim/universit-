public class Client {

    public static void main(String[] args) {
        Biglietto b = new Biglietto();

        System.out.println("--- CREAZIONE BIGLIETTO ---");
        b.Mostra();

        System.out.println("\n--- PRENOTAZIONE ---");
        b.prenota("Mario Rossi");
        b.Mostra();

        System.out.println("\n--- TENTATIVO DI CAMBIO NOME ---");
        b.prenota("Luigi Bianchi"); // Riprova a intestare quando è già bloccato

        System.out.println("\n--- ACQUISTO ---");
        b.compra();
        b.Mostra();

        System.out.println("\n--- TENTATIVO DI CANCELLAZIONE ---");
        b.cancella(); // Prova a cancellare un biglietto già venduto
    }
}