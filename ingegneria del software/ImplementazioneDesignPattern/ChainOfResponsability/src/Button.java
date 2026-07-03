public class Button implements Handler{

    private Handler next;
    public Button(Handler n){
        next = n;
    }

    @Override
    public void HandleRequest(){

        if(next!=null){
            System.out.println("Button: inoltro richiesta al successore\n");
            next.HandleRequest();
        }
        else{
            System.out.println("Button: Assistenza\n");
        }
    }
    @Override
    public void activate(){

        System.out.println("sono un bottone\n");
    }

    @Override
    public void setNext(Handler next){
        this.next = next;
    }
}
