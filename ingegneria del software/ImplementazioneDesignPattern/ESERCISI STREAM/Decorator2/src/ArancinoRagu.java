public class ArancinoRagu extends DecoratoreArancini{

    ArancinoRagu(Arancino arancino) {
        super(arancino);
    }

    @Override
    public String getDescrizione() {
        return arancino.getDescrizione()+" SUPER RAGU ";
    }
    @Override
    public int getCosto() {
        return arancino.getCosto()+50;
    }
}
