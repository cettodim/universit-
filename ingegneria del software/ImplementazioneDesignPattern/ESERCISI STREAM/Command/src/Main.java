public class Main {
    public static void main(String[] args) {

        // 1. Creiamo il Ricevitore (l'oggetto reale che fa il lavoro)
        Luce lampadaSalotto = new Luce();

        // 2. Creiamo i Comandi (i bigliettini con le istruzioni), 
        // dicendogli su quale oggetto devono agire
        Comando accendi = new ComandoAccendiLuce(lampadaSalotto);
        Comando spegni = new SpegniLuce(lampadaSalotto);

        // 3. Creiamo l'Invocatore (il telecomando vuoto)
        Telecomando telecomando = new Telecomando();

        // 4. Programmiamo il telecomando per accendere la luce e lo premiamo
        System.out.println("--- Provo ad accendere ---");
        telecomando.SetComando(accendi);
        telecomando.premi();

        // 5. Riprogrammiamo il telecomando per spegnere la luce e lo premiamo
        System.out.println("\n--- Provo a spegnere ---");
        telecomando.SetComando(spegni);
        telecomando.premi();
    }
}