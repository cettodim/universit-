public class main {
    public static void main(String[] args) {

        // 1. Istanziamo le Implementazioni (i circuiti di pagamento)
        GestorePagamento paypal = new APIProviderPayPal();
        GestorePagamento cartaDiCredito = new GatewayCartaDiCredito();

        // 2. Testiamo una Spesa Singola collegata a PayPal
        System.out.println("=== TEST 1: Spesa Singola tramite PayPal ===");
        TransizioneFinanziaria spesaUnaTantum = new SpesaSingola(paypal);
        spesaUnaTantum.RegistraTransizione();

        System.out.println("\n============================================\n");

        // 3. Testiamo un Abbonamento collegato alla Carta di Credito
        System.out.println("=== TEST 2: Abbonamento (3 mesi) tramite Carta di Credito ===");
        TransizioneFinanziaria abbonamento = new AbbonamentoRicorrente(cartaDiCredito, 3);
        abbonamento.RegistraTransizione();

        System.out.println("\n============================================\n");

        // 4. Scambiamo le combinazioni senza dover creare nuove classi!
        System.out.println("=== TEST 3: Spesa Singola tramite Carta di Credito ===");
        TransizioneFinanziaria spesaImprevista = new SpesaSingola(cartaDiCredito);
        spesaImprevista.RegistraTransizione();
    }
}