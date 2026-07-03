public class Main {
    public static void main(String[] args) {


        FactoryMac factoryMac = new FactoryMac();
        Bottone bottoneMac = factoryMac.createBottone();
        Checkbox checkboxMac = factoryMac.createCheckbox();

        FactoryWindows factorywind= new FactoryWindows();

        factorywind.createBottone();
        Checkbox checkboxWindows = factorywind.createCheckbox();
    }
}
