public class AvvisoManutenzione extends Messaggio{

    AvvisoManutenzione(CanaleDiComunicazione c){
        super(c);
    }

    @Override
    public void Messaggio(String testo){
        System.out.println("Disservizio Temporaneo inviato tramite"+testo + c.metodoInvio());
    }
}
