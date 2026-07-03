public abstract class TrackerComponent {
    protected TrackerMediator mediator;

    TrackerComponent(TrackerMediator mediator) {
        this.mediator = mediator;
    }
}