public interface TrackerMediator {
    // Aggiungo 'Object payload' per permettere il passaggio di dati (es. l'importo)
    void notify(TrackerComponent sender, String event, Object payload);
}