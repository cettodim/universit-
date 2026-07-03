public class FactoryWindows implements GUIfacto{

    @Override
    public Bottone createBottone() {
        return new BottoneWindows();
    }
    @Override
    public Checkbox createCheckbox() {
        return new CheckboxWindows();
    }
}
