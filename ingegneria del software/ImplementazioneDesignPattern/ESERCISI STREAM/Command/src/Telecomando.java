public class Telecomando {
    private Comando comando;

    public void SetComando(Comando comando){
        this.comando = comando;
    }
    public void premi(){
        if(comando!=null){
            comando.esegui();
        }
    }
}
