public class FactoryMac implements GUIfacto{
    @Override
    public Checkbox createCheckbox() {
        return new CheckboxMAC();
    }

    @Override
    public Bottone createBottone() {
        return new BottoneMac();
    }
}
