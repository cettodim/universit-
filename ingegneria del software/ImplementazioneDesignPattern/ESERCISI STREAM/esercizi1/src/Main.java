public class Main {
    public static void main(String[] args){
        Lampadina lampadina = new Lampadina();
        ComandoAccendi a=new ComandoAccendi(lampadina);

        Telecomando telecomando=new Telecomando(a);

        telecomando.esegui();
    }
}
