public class Client {
    public static void main(String[] args) {
        // 1. Il Text è l'ultimo anello (nessun successore)
        Button b = new Button(null);
        Text t = new Text(b);

        // 2. Il Button è il primo anello (il suo successore è t)


        // Simulo il comportamento normale
        t.activate();
        b.activate();

        System.out.println("\n--- L'utente chiede aiuto sul Bottone ---");
        // 3. Innesco la catena partendo dal bottone
        t.HandleRequest();
    }
}