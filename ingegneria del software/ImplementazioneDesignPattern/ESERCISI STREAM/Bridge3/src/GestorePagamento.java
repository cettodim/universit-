public interface GestorePagamento {

    public void verificaFondi();

    public void autorizzaPagamento();

    public void eseguiTrasferimento(int tot);

}
