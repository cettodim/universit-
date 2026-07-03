public abstract class Messaggio {

    CanaleDiComunicazione c;
    Messaggio(CanaleDiComunicazione c){
        this.c = c;
    }
    public abstract void Messaggio(String testo);

}
