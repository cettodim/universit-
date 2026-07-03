import java.util.Scanner;

public class KeyListener implements Elemento{

    private Mediator med;

    public KeyListener(Mediator m){med=m;}

    public String doWork(){
        Scanner sc = new Scanner(System.in);
        System.out.println("Inserisci un dato (0 o 'esci' per fermare): \n");
        String dato = sc.nextLine();
        return (dato);
    }

    @Override
    public void put(String dato) {
    }

    @Override
    public void alert() {
        System.out.print("KEYLISTENER: LETTURA INTERROTTA ");
    }
}
