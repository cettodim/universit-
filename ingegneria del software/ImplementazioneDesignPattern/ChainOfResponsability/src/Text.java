public class Text implements Handler{

    private Handler next;
    public Text(Handler n){
        next = n;
    }

    @Override
    public void HandleRequest(){
        if(next!=null){
            System.out.println("TEXT: inoltro richiesta al successore\n");
            next.HandleRequest();
        }
        else{
            System.out.println("Text: Assistenza\n");
        }
    }
    @Override
    public void activate(){

        System.out.println("sono un testo\n");
    }

    @Override
    public void setNext(Handler next){
        this.next = next;
    }
}
