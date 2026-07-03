public class PizzeriaFactory implements factory{

   @Override
    public Pizza createPizza(String tipo){
       if(tipo.equalsIgnoreCase("margherita")){
           return new Margherita();
       }
       else if(tipo.equalsIgnoreCase("salame")){
           return new Diavola();
       }
       else {
           return null;
       }
   }
}
