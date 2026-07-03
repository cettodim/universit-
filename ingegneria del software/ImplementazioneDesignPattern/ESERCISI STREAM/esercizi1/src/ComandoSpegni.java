public class ComandoSpegni implements Comando {
    Lampadina lampadina;
    ComandoSpegni(Lampadina lampadina) {
        this.lampadina = lampadina;
    }
    @Override
    public void esegui() {
        lampadina.spegni();
    }
}
