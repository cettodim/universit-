public class BudgetAnalyzer extends TrackerComponent {

    private double currentBudget = 100.0; // Budget fisso per l'esercizio

    BudgetAnalyzer(TrackerMediator mediator) {
        super(mediator);
    }

    public void checkBudgetLimits(double expenseAmount) {
        System.out.println("Analyzer: Controllo se la spesa di " + expenseAmount + "€ rientra nel budget...");
        currentBudget = currentBudget- expenseAmount;
        if(currentBudget<0){
            mediator.notify(this, "ROSSO NEL CONTO", expenseAmount );

        }
    }
}