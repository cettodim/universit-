
public class Disponibile implements StatoBiglietto {

    @Override
    public void mostra() {}
    @Override
    public StatoBiglietto paga() {
        System.out.println("DISP: Bisogna prima intestarlo per pagarlo\n");
        return this;
    }

    @Override
    public StatoBiglietto cancella() {
        System.out.println("DISP: è gia disponibile, non c'è nulla da cancellare\n");
        return this;
    }
@Override
    public StatoBiglietto intesta(String nome) {
        System.out.println("DISP: cambia stato da disponibile a bloccato\n");
        return new Bloccato().intesta(nome);
    }

}
