public class BudgetManagerMediator implements TrackerMediator {

    SubscriptionInput subscription;
    BudgetAnalyzer budgetAnalyzer;
    AlertSystem alertSystem;

    public void setBudgetAnalyzer(BudgetAnalyzer budgetAnalyzer) {
        this.budgetAnalyzer = budgetAnalyzer;
    }
    public void setAlertSystem(AlertSystem alertSystem) {
        this.alertSystem = alertSystem;
    }
    public void setSubscription(SubscriptionInput subscription) {
        this.subscription = subscription;
    }


    @Override
    public void notify(TrackerComponent sender, String event, Object payload) {

        // FLUSSO 1: È stata inserita una nuova spesa
        if (sender instanceof SubscriptionInput && event.equals("NEW_EXPENSE")) {

            // Il mediatore sa che il payload in questo caso è il costo (un double)
            double expenseCost = (Double) payload;

            // Il mediatore ordina all'Analyzer di fare i suoi calcoli
            budgetAnalyzer.checkBudgetLimits(expenseCost);
        }

        // FLUSSO 2: Il budget è sceso sotto lo zero
        else if (sender instanceof BudgetAnalyzer && event.equals("ROSSO NEL CONTO")) {

            // Il mediatore ha ricevuto l'allarme dall'Analyzer e lo passa all'AlertSystem
            double overBudgetAmount = (Double) payload;

            alertSystem.triggerWarning("Attenzione! Hai sforato il budget. Ultima spesa: " + overBudgetAmount + "€");
        }}
}