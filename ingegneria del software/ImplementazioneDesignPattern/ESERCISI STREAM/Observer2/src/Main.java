public class Main {
    public static void main(String[] args) {

        PartitaCalcio p=new PartitaCalcio();
        TabelloneGrafico tg=new TabelloneGrafico();
        FeedCronaca fc=new FeedCronaca();
        p.AggiungiOsservatore(tg);
        p.AggiungiOsservatore(fc);

        p.notifyOsservatori("SCURREGGAI 2 CAZZINERI 0");

    }
}
