public class GatewayCartaDiCredito implements GestorePagamento{
    int fondi= 1000;
    @Override
    public void verificaFondi() {
        System.out.println("GatewayCartaDiCredito fondi = "+ fondi);
    }

    @Override
    public void autorizzaPagamento() {
        System.out.println("GatewayCartaDiCredito autorizzaPagamento");
    }

    @Override
    public void eseguiTrasferimento(int tot) {
        fondi= fondi - tot;
    }
}
