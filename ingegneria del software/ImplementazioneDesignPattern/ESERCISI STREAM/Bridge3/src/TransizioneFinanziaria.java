public abstract class TransizioneFinanziaria {

    protected GestorePagamento Gestore;
    TransizioneFinanziaria(GestorePagamento p){
        Gestore = p;
    }
    public abstract void RegistraTransizione();
}

