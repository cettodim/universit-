public class SubscriptionInput extends TrackerComponent {

    SubscriptionInput(TrackerMediator mediator) {
        super(mediator);
    }
    public void addSubscription(String name, double cost) {
        System.out.println("Input: Ricevuto nuovo abbonamento a " + name + " (" + cost + "€)");
        mediator.notify(this, "NEW_EXPENSE", cost);
    }
}