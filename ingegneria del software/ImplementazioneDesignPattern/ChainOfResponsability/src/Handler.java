public interface Handler {

    void HandleRequest();
    void activate();
    void setNext(Handler next);
}
