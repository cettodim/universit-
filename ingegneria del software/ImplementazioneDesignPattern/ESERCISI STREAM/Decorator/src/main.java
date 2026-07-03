public class main {
    public static void main(String[] args) {
        Spada s=new SpadaBase();
        int a=s.getDanno();
        String b=s.getDescrizione();
        Spada ss= new SpadaInfuocata(s);
        String c=ss.getDescrizione();
        int d=ss.getDanno();
        Spada SSS=new SpadaAvvelenata(ss);
        String e=SSS.getDescrizione();
        int f=SSS.getDanno();
        System.out.println(a);
        System.out.println(b);
        System.out.println(c);
        System.out.println(d);
        System.out.println(e);
        System.out.println(f);
    }
}
