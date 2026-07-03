public class AdattatoreUsbA implements PortaUsbC{
    PortaUsbA porta;
    public AdattatoreUsbA(PortaUsbA p){
        porta = p;
    }
    @Override
    public void connettiUsbC(){
        porta.connetti();
    }
}
