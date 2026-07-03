public class Rettangolo extends Forma {
    private int a, b, c, d;

    // Il costruttore riceve i punti dal main e li salva nelle sue variabili
    public Rettangolo(int xi, int yi, int xf, int yf) {
        a = xi;
        b = yi;
        c = xf;
        d = yf;
    }

    // L'implementazione del metodo astratto!
    @Override
    public void draw() {
        // La logica geometrica del rettangolo: traccia 4 linee usando il "ponte"
        drawLine(a, b, c, b); // linea orizzontale superiore
        drawLine(a, b, a, d); // linea verticale sinistra
        drawLine(c, b, c, d); // linea verticale destra
        drawLine(a, d, c, d); // linea orizzontale inferiore
    }
}   