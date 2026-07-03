    public abstract class messaggio {

        messaggioInviato inv;
        messaggio(messaggioInviato testo){
            inv = testo;
        }
        public abstract void send();

    }
