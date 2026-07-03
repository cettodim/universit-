public class Main {
    public static void main(String[] args) {

        ComputerBuilder builder = new ComputerGamingBuilder();

        Computer mioPC = builder
                .setCPU("Intel Core i9")
                .setRAM("32GB DDR5")
                .setSchedaVideo("NVIDIA RTX 4090")
                .setArchiviazione("2TB SSD M.2")
                .build();

        System.out.println("--- PC Assemblato ---");
        mioPC.MostraSpecifiche();

        // IL BELLO DEL BUILDER:
        // Possiamo creare un altro PC senza specificare tutto!
        Computer pcUfficio = new ComputerGamingBuilder()
                .setCPU("Intel Core i5")
                .setRAM("8GB")
                // Non metto la GPU dedicata
                .build();

        System.out.println("\n--- PC Ufficio ---");
        pcUfficio.MostraSpecifiche();
    }
}
