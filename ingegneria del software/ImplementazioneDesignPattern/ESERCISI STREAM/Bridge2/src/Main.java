public class Main {
    public static void main(String[] args) {

        CanaleDiComunicazione c= new EmailSender();
        CanaleDiComunicazione c1= new SmsSender();
        CanaleDiComunicazione c2= new TelegramSender();


        Messaggio m= new AllertaCritica(c2);
        m.Messaggio("SCORREGGIONE POTENTE");


    }
}
