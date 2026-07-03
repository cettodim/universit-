public class AbbonamentoRicorrente extends TransizioneFinanziaria {

    private int mesiDiAbbonamento;

    AbbonamentoRicorrente(GestorePagamento p, int mesiDiAbbonamento){
        super(p);
        this.mesiDiAbbonamento = mesiDiAbbonamento;
    }

    @Override
    public void RegistraTransizione(){
        System.out.println("--- Inizio setup abbonamento per " + mesiDiAbbonamento + " mesi ---");

        // Per un abbonamento, magari verifichiamo e autorizziamo una sola volta all'inizio
        Gestore.verificaFondi();
        Gestore.autorizzaPagamento();

        // E poi eseguiamo i trasferimenti in modo ciclico
        for(int i = 1; i <= mesiDiAbbonamento; i++) {
            System.out.println("Addebito mese " + i);
            Gestore.eseguiTrasferimento(10); // Costo mensile inferiore
        }
        System.out.println("--- Ciclo di fatturazione completato ---");
    }
}