import java.util.Scanner;

public class caffe extends BevandaCalda{

    @Override
    void prepara() {
        System.out.println("Preparo la capsula per il caffe\n");
    }

    @Override
    void AggiungiCondimenti() {
        System.out.println("Aggiungo condimenti per il caffe\n");
    }
    public boolean clienteVuoleCondimenti(){
        String r= chiediUtente();

        if(r.startsWith("s")){return true;}
        else{return false;}

    }

    String chiediUtente(){
        System.out.println("vuoi condimenti nel caffe?");
        String r="";
        Scanner sc=new Scanner(System.in);
        r=sc.nextLine();
        if(r.toLowerCase().startsWith("s")){return "s";}
        else{return "No";}
    }
}
