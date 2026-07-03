public class Client {
    public static void main(String[] args) {
        VecchioGatawey v=new VecchioGatawey("asd0");
        Adapter a=new Adapter(v);

        a.autorizzaPagamento(234);


    }
}
