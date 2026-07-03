public class Main {
    public static void main(String[] args) {

        Prodotto p= new Prodotto("scoreggia", 20);
        Prodotto p1= new Prodotto("piede", 356);
        Prodotto p2= new Prodotto("moto", 35);
        Prodotto p3= new Prodotto("dito", 26);

        Scatolone s= new Scatolone();
        s.aggiungi(p);
        s.aggiungi(p1);
        s.aggiungi(p2);
        s.aggiungi(p3);

        double t=s.getPrezzo();
        System.out.println(t);
        Scatolone s1 = new Scatolone();
        s1.aggiungi(s);
        double w=s1.getPrezzo();
        System.out.println(w);

    }
}

