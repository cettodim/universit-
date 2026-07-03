import java.time.LocalDate;

public interface Agenda
{

    public void aggiungi(String evento, LocalDate data);

    public void stampa();

    public Agenda clone();
}
