public class Telecomando {
    Comando comando;
    public Telecomando(Comando c) {
        comando=c;
    }

    public void setComando(Comando comando) {
        this.comando = comando;
    }
    public void esegui(){
        comando.esegui();
    }
}
