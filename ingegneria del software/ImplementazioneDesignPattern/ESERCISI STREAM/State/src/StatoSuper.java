public class StatoSuper implements Stato{

    @Override
    public void salta(){
        System.out.println("Salto ALTISSIMO\n");
    }
    @Override
    public void RaccogliFungo(Personaggio p) {
        System.out.println("Fungo Gia mangiato ottengo 100 punti\n");
    }
}
