public class FeedCronaca implements Osservatore{

    @Override
    public void notifyoss(String squadra) {
        System.out.println(squadra+" HA SEGNATO AGGIORNATO AGGIORNAMENTO CRONACA");
    }
}
