public class Main {
    public static void main(String[] args) {

        PortaUsbA portaA = new PortaUsbA();
        PortaUsbC portaB = new AdattatoreUsbA(portaA);

        portaB.connettiUsbC();


    }
}
