public abstract class DecoratoreArancini implements Arancino{
    Arancino arancino;
    public DecoratoreArancini(Arancino arancino) {
        this.arancino = arancino;
    }

    @Override
    public String getDescrizione() {
        return arancino.getDescrizione();
    }
    @Override
    public int getCosto() {
        return arancino.getCosto();
    }
}
