public class Main {

    public static void main(String[] args) {

        // 1. Creiamo la nostra figura geometrica specifica passando le coordinate
        Forma mioRettangolo = new Rettangolo(10, 20, 50, 60);

        // 2. Vogliamo disegnarlo sulla Piattaforma 1.
        // Creiamo l'implementatore e lo "iniettiamo" nella forma tramite il ponte
        System.out.println("--- Test Piattaforma 1 ---");
        mioRettangolo.setImplementor(new V1Drawing());

        // 3. Diciamo alla forma di disegnarsi. Lei userà ciecamente V1Drawing.
        mioRettangolo.draw();

        System.out.println("\n--- Test Piattaforma 2 ---");

        // 4. Cambiamo piattaforma AL VOLO. Non creiamo un nuovo rettangolo,
        // cambiamo solo il motore grafico interno.
        mioRettangolo.setImplementor(new V2Drawing());

        // 5. Diciamo di nuovo alla forma di disegnarsi. Ora userà V2Drawing.
        mioRettangolo.draw();
    }
}