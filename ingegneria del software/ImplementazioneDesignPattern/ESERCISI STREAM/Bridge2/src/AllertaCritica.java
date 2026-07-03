public class AllertaCritica extends Messaggio{

    AllertaCritica(CanaleDiComunicazione c){
        super(c);
    }

    @Override
    public void Messaggio(String testo){
        System.out.println("ATTENZIONE PROBLEMA PROBLEMA"+testo + c.metodoInvio());
    }

}
