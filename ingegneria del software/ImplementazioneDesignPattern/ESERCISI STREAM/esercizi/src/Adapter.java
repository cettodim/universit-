public class Adapter implements PagamentoModerno{

    VecchioGatawey g;
    public Adapter(VecchioGatawey g) {
        this.g = g;
    }
    public void autorizzaPagamento(double importoEuro) {
        importoEuro = importoEuro*1.10;
        g.processaTransazioneInDollari(importoEuro);

    }


}
