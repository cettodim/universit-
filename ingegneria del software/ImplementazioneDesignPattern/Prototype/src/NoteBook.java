import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class NoteBook implements Agenda {
    ArrayList<String> note= new ArrayList<>();
    public NoteBook(){}
    private NoteBook(List<String> lista){
        note.addAll(lista);
    }



    @Override
    public void aggiungi(String evento, LocalDate data) {
        String s="";
        s=s+evento+""+data;
        note.add(s);
    }
    

    @Override
    public void stampa() {
        for(int i=0; i<note.size();i++){
            System.out.println(note.get(i));
        }
    }

    @Override
    public Agenda clone() {
        NoteBook clone= new NoteBook(note);
        return clone;
    }
}
