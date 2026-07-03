public class AlertSystem extends TrackerComponent {

    AlertSystem(TrackerMediator mediator) {
        super(mediator);
    }

    public void triggerWarning(String message) {
        System.out.println("Warning: " + message);
    }
}