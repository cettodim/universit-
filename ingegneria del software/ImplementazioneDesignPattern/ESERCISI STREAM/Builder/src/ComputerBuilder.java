public interface ComputerBuilder {
    ComputerBuilder setCPU(String cpu);
    ComputerBuilder setRAM(String ram);
    ComputerBuilder setSchedaVideo(String gpu);
    ComputerBuilder setArchiviazione(String archiviazione);
    Computer build();
}
