public class ArancinoPistacchio extends DecoratoreArancini{

    public ArancinoPistacchio(Arancino a) {
        super(a);
    }

    @Override
    public int getCosto() {
        return arancino.getCosto()+20;
    }
    @Override
    public String getDescrizione() {
        return arancino.getDescrizione()+" SUPER PISTACCHIOSO ";
    }
}
