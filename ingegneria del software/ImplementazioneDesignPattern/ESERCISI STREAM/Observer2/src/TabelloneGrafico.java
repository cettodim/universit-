public class TabelloneGrafico implements Osservatore{

    @Override
    public void notifyoss(String squadra) {
        System.out.println(squadra+" HA SEGNATO TABELLONE AGGIORNATO");
    }
}
