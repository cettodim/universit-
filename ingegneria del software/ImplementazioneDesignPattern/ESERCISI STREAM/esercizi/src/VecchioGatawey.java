public record VecchioGatawey(String codiceTerminale) {

    public void processaTransazioneInDollari(double importoDollari) {
        System.out.println("Transazione di $" + importoDollari + " processata dal terminale " + codiceTerminale);
    }
}