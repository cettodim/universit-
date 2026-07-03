public class SpesaSingola extends TransizioneFinanziaria{

    SpesaSingola(GestorePagamento p){
        super(p);
    }
    @Override
    public void RegistraTransizione(){
        Gestore.verificaFondi();
        Gestore.autorizzaPagamento();
        Gestore.eseguiTrasferimento(20);
    }
}
