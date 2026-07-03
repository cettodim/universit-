public class main {

    public static void main(String[] args) {

        Arancino a= new ArancinoBase();

        Arancino b= new ArancinoPistacchio(a);

        Arancino c= new ArancinoRagu(b);



        System.out.println(a.getDescrizione()+ a.getCosto());

        System.out.println(b.getDescrizione()+ b.getCosto());

        System.out.println(c.getDescrizione()+ c.getCosto());
    }
}
