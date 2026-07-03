public class Main {
    public static void main(String[] args) {

        // 1. Creiamo le nostre implementazioni (I "Motori" di invio)
        messaggioInviato canaleEmail = new Email();
        messaggioInviato canaleSms = new SMS();

        // 2. Creiamo i messaggi e "iniettiamo" il canale desiderato nel costruttore

        // Messaggio standard via Email
        messaggio msg1 = new StandardMessaggio("Riunione di team spostata alle 15:00.", canaleEmail);

        // Messaggio standard via SMS
        messaggio msg2 = new StandardMessaggio("Il tuo pacco è in consegna.", canaleSms);

        // Messaggio urgente via Email
        messaggio msg3 = new UrgenteMessaggio("I server sono irraggiungibili!", canaleEmail);

        // Messaggio urgente via SMS
        messaggio msg4 = new UrgenteMessaggio("Scadenza progetto imminente!", canaleSms);

        // 3. Facciamo partire gli invii
        System.out.println("--- INIZIO TEST INVIO ---");
        msg1.send();
        msg2.send();
        msg3.send();
        msg4.send();
    }
}