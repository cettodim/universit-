import java.io.FileWriter;
import java.io.IOException;
import java.util.List;

public class Store implements Observer{

    public void update(Subject s, Object o){

        List<String> listaNomi = (List<String>) o;
        try (FileWriter f = new FileWriter("nomi.txt")) {

            // Scorriamo la lista e scriviamo ogni nome sul file
            for (String nome : listaNomi) {
                f.write(nome + "\n");
            }

        System.out.println("STORE: Notifica ricevuta! File 'nomi.txt' aggiornato con: " + listaNomi);
    } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}
