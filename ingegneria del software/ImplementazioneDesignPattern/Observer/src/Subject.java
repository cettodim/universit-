import java.util.ArrayList;
import java.util.List;


public class Subject
{
    private boolean change=false;
    List<Observer> Lista=new ArrayList<Observer>();

    void attach(Observer o){
        Lista.add(o);
    }
    void detach(Observer o){
        Lista.remove(o);
    }
    void setchange(){
        change=true;
    }

    void notify(Object state){
        if(!change){return;}
        else{
            for(Observer o: Lista){
            o.update(this,state);

        }
            change=false;
        }

    }
}
