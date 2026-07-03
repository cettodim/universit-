import java.util.List;
import java.util.ArrayList;

public class Logs {

    private static Logs obj;

    private List<String> l = new ArrayList<>();

    private Logs() {
        empty();
    }


    public static Logs getInstance() {
        if(obj == null){
            obj = new Logs();
        }
        return obj;
    }

    public void record(String s) {
        l.add(s);
    }


    public String dumpAll() {
        String acc = "";
        for(String s : l) {
            acc = acc + s;
        }
        return acc;
    }


    public String dumpLast() {
        return l.get(l.size() - 1);
    }

    public void empty() {
        l.clear();
    }
}