import java.time.LocalDate;

public class Main {
    public static void main(String args[]){

        NoteBook originale =new NoteBook();

        originale.aggiungi("cazzettonero", LocalDate.of(2026,3,5));
        originale.aggiungi("pispisp", LocalDate.of(2026,2,1));
        Agenda clone= originale.clone();

        clone.aggiungi("peli", LocalDate.of(2026,1,3));

        System.out.println("------------ORIGINALE------------\n");
        originale.stampa();
        System.out.println("------------CLONE------------\n");
        clone.stampa();
}}
