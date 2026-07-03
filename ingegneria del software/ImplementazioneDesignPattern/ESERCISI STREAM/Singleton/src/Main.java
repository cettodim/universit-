public class Main {
    public static void main(String[] args) {

    Registro r= RegistroIncassi.getIstance();

    r.aggiungiIncasso(50);
    double a= r.getTotale();
    System.out.println(a);

    Registro r1= RegistroIncassi.getIstance();

    r1.aggiungiIncasso(-50);
    r.aggiungiIncasso(150);
    r1.aggiungiIncasso(-20);
        a= r.getTotale();
        System.out.println(a);

        a= r1.getTotale();
        System.out.println(a);
    }
}
