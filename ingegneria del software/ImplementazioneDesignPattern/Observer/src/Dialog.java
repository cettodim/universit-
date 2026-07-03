public class Dialog {

    public static void main(String[] args) {
        // 1. Creiamo il ConcreteSubject (la rubrica)
        AddBook book = new AddBook();

        // 2. Creiamo il ConcreteObserver (il sistema di salvataggio)
        Store st = new Store();

        // 3. Iscrizione: colleghiamo l'osservatore alla rubrica
        book.attach(st);

        // 4. Azione: inseriamo i dati e scateniamo la reazione a catena
        System.out.println("Inserimento di Mario Rossi...");
        book.insert("Mario Rossi");

        System.out.println("Inserimento di Luigi Bianchi...");
        book.insert("Luigi Bianchi");
    }
}