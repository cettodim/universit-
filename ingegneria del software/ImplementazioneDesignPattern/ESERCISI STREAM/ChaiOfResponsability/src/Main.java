public class Main {
    public static void main(String args[]){

        GestoreSupporto operatore= new OperatoreBase();
        GestoreSupporto Tecnico=  new Tecnico();
        GestoreSupporto Manager= new Manager();

        operatore.SetSucc(Tecnico);
        Tecnico.SetSucc(Manager);

        operatore.GestoreRichiesta(3,"cacca addosso");
        operatore.GestoreRichiesta(4,"cacca doppia");
        operatore.GestoreRichiesta(2,"cacca doppia");
        Tecnico.GestoreRichiesta(1,"cacca 1");


    }
}
