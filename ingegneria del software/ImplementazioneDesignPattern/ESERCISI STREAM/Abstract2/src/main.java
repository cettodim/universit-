public class main {

    public static void main(String[] args) {

        GuiFactory g= new UbuntuFactory();
        GuiFactory w= new FactoryWindows();

        FinestraDashboard f = g.creaFinestra();
        Pulsante p = w.creaPulsante();

        f.finestra();
        p.premi();

    }
}
