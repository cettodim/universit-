public class Bloccato implements StatoBiglietto{

    private String nome;
    @Override
    public void mostra(){
        System.out.println("Nome: "+this.nome);
    }
    @Override
    public StatoBiglietto intesta(String n){
        System.out.println("BLOC inserito nuovo intestatario\n");
        nome=n;
        return this;
    }


    @Override
    public StatoBiglietto paga(){

            System.out.println("BLOC: cambia stato da bloccato a venduto\n");
            return new Venduto(nome).paga();
    }
    @Override
    public StatoBiglietto cancella(){
        System.out.println("BLOC Cambia stato da bloccato a disponibile\n");
        return new Disponibile();
    }
}
