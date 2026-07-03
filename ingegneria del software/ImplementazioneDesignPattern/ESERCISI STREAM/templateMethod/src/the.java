import java.util.Scanner;

public class the extends BevandaCalda{

    @Override
    void prepara() {
        System.out.println("Preparando the\n");
    }

    @Override
    void AggiungiCondimenti() {
        System.out.println("Aggiungi condimenti per il the verde\n");
    }

    @Override
    public boolean clienteVuoleCondimenti(){
        String r= chiediUtente();


        if(r.startsWith("s")){return true;}
        else{return false;}

    }

    String chiediUtente(){
        System.out.println("vuoi condimenti nel the?");
        String r="";
        Scanner sc=new Scanner(System.in);
        r=sc.nextLine();
        if(r.toLowerCase().startsWith("s")){return "s";}
        else{return "No";}
    }
}
