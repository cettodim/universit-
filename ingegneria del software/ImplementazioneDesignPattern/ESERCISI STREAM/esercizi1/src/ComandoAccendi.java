public class ComandoAccendi implements Comando{
    Lampadina lampadina;
    ComandoAccendi(Lampadina lampadina) {
        this.lampadina = lampadina;
    }
    @Override
    public void esegui() {
        lampadina.accendi();
    }
}
