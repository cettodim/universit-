public class Central implements Mediator {

    private KeyListener tastiera;
    private Numeri numeri;
    private Nomi nomi;
    private boolean inEsecuzione = true;

    // 1. Costruttore: senza parametri, crea lui i colleghi passando se stesso (this)
    public Central() {
        tastiera = new KeyListener(this);
        numeri = new Numeri(this);
        nomi = new Nomi(this);
    }

    // 2. Metodo operativo: orchestra il traffico
    public void inizia() {
        System.out.println("--- AVVIO SISTEMA MEDIATOR ---");

        while (inEsecuzione) {
            // Central chiede attivamente alla tastiera di leggere un dato
            String dato = tastiera.doWork();

            // Central smista il dato ai colleghi passivi
            // Aggiungiamo un controllo per evitare di smistare dati se il sistema è stato appena fermato
            if (inEsecuzione) {
                numeri.put(dato);
            }
            if (inEsecuzione) {
                nomi.put(dato);
            }
        }

        System.out.println("--- SISTEMA TERMINATO ---");
    }

    // 3. Metodo dell'interfaccia Mediator: spegne il sistema in modo pulito
    @Override
    public void stop() {
        inEsecuzione = false; // Interrompe il ciclo while

        System.out.println("\nCENTRAL: Ricevuto comando di STOP. Avviso tutti i colleghi...");

        // Il mediatore avvisa tutti i colleghi dell'interruzione
        tastiera.alert();
        numeri.alert();
        nomi.alert();
        System.out.println();
    }

    // 4. Main: il Client che avvia tutto
    public static void main(String[] args) {
        Central centro = new Central();
        centro.inizia();
    }
}