public class V2Drawing implements Drawing {
    @Override
    public void drawLine(int x1, int y1, int x2, int y2) {
        System.out.println("Piattaforma 2: traccio linea con line() da (" + x1 + "," + y1 + ") a (" + x2 + "," + y2 + ")");
    }
}