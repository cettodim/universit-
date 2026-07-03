import java.util.Scanner;

public class Main {
    public static void main(String[] args) {

        System.out.println("che pizza vuoi? Salame oppure Margherita?\n");
        String a="";
        Scanner sc = new Scanner(System.in);
        a=sc.nextLine();
        PizzeriaFactory a1 = new PizzeriaFactory();
        Pizza b= a1.createPizza(a);
        String c= b.prepara();
        System.out.println(c);
    }
}
