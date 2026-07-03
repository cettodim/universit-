import java.util.ArrayList;
import java.util.List;

public class AddBook extends Subject{

    private List<String> nomi=new ArrayList<>();
    public void insert(String nome){
        if(nomi.contains(nome)){return;}
        nomi.add(nome);
        setchange();
        notify(nomi);
    }

}
