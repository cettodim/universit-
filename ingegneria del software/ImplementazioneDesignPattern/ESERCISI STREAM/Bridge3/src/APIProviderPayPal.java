public class APIProviderPayPal implements GestorePagamento{
    int fondi=1000;
    @Override
    public void verificaFondi(){
        System.out.println("Verificando fondi"+ fondi);
    }

    @Override
    public void autorizzaPagamento() {
        System.out.println("Autorizzando pagamento");
    }
    @Override
    public void eseguiTrasferimento(int tot) {
        fondi = fondi - tot;
    }
}

