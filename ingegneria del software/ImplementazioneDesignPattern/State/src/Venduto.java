public class Venduto implements StatoBiglietto {
    private String nome;
    Venduto(String n){nome=n;}
    @Override
    public void mostra() {
        System.out.println("VEND: nome:\n"+nome);
    }

    @Override
    public StatoBiglietto intesta(String nome) {
        System.out.println("VEND non può cambiare intestatario\n"+nome);
        return this;
    }

    @Override
    public StatoBiglietto cancella() {
        System.out.println("VEND Non può cambiare stato da venduto a disponibile\n");
        return this;
    }

    @Override
    public StatoBiglietto paga() {
        System.out.println("VEND pagamento effettuato\n");
        return this;
    }
}
