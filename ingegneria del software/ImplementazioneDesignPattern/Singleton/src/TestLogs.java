public class TestLogs {
    // Otteniamo l'unica istanza consentita dal Singleton
    private Logs lg = Logs.getInstance();

    // Metodo per preparare i dati di partenza
    private void initLogs() {
        lg.empty();
        lg.record("one ");
        lg.record("two ");
        lg.record("three ");
    }
    private void outLogs(){

        String s = lg.dumpAll();
        System.out.println(s);
    }

    private void ultimoLogs(){

        String s= lg.dumpLast();
        System.out.println(s);
    }

    // Metodo che esegue la verifica vera e propria
    public void testAll() {
        initLogs();
        // Controlliamo se la concatenazione è esattamente quella attesa
        if (lg.dumpAll().equals("one two three ")) {
            System.out.println("OK test logs all");
        } else {
            System.out.println("FAILED test logs all");
        }
    }

    public static void main(String[] args) {
        TestLogs test = new TestLogs();
        test.testAll();
        test.outLogs();
        test.ultimoLogs();


    }
}