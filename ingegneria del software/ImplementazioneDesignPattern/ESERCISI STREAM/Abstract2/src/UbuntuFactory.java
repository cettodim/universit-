public class UbuntuFactory extends GuiFactory{

    @Override
    public Pulsante creaPulsante() {
        return new PulsanteUbuntu();
    }
    @Override
    public FinestraDashboard creaFinestra() {
        return new FinestraDashboardUbuntu();
    }
}
