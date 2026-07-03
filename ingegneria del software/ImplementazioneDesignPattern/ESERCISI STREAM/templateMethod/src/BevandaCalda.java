abstract class BevandaCalda {

    public final void preparaRicetta(){
        bolliAcqua();
        prepara();
        VersaInTazza();
        if(clienteVuoleCondimenti()){
        AggiungiCondimenti();
    }
    }

    void bolliAcqua(){
        System.out.println("Bolli acqua\n");
    };
    abstract void prepara();
    void VersaInTazza(){
        System.out.println("Versa In Tazza\n");
    };
    abstract void AggiungiCondimenti();
    public boolean clienteVuoleCondimenti(){return true;}


}
