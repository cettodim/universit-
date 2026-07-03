public class Computer {
    String cpu;
    String ram;
    String schedaVideo;
    String Archiviazione;

     Computer(String c, String r, String s, String a){
        cpu=c;
        ram=r;
        schedaVideo=s;
        Archiviazione=a;
    }

    public void MostraSpecifiche(){

        System.out.println("CPU:"+cpu);
        System.out.println("RAM:"+ram);
        System.out.println("SchedaVideo:"+schedaVideo);
        System.out.println("Archiviazione:"+Archiviazione);
    }


}
