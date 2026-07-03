public class FactoryWindows extends GuiFactory{

    @Override
    public Pulsante creaPulsante() {
        return new PulsanteWindows();
    }
    @Override
    public FinestraDashboard creaFinestra() {
        return new FinestraDashboardwindows();
    }
}
