public class ComputerGamingBuilder implements ComputerBuilder{

    String cpu="Non Specificato";
    String ram="Non Specificato";
    String schedaVideo="Non Specificato";
    String Archiviazione="Non Specificato";

    @Override
    public ComputerBuilder setCPU(String g) {
        cpu=g;
        return this;
    }
    @Override
    public ComputerBuilder setRAM(String r) {
        ram=r;
        return this;
    }

    public ComputerBuilder setArchiviazione(String a) {
        Archiviazione=a;
        return this;
    }
@Override
    public ComputerBuilder setSchedaVideo(String c) {
        schedaVideo=c;
        return this;
    }

    @Override
    public Computer build() {
        Computer computer=new Computer(cpu,ram,schedaVideo,Archiviazione);
        return computer;
    }
}
