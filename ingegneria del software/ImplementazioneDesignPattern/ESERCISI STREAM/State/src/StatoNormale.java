public class StatoNormale implements Stato {

    @Override
    public void salta(){
        System.out.println("Boing salto normale\n");
    }
    @Override
    public void RaccogliFungo(Personaggio p) {
        System.out.println("Fungo Mangiato Divento Super\n");
        p.setStato(new StatoSuper());
    }

}
