public class TestForSavePoint {
    public static void test(){
        SavePoint sp = Database.setSavePoint();
        SavePoint sp2 = Database.setSavePoint();
        SavePoint sp3 = Database.setSavePoint();
        SavePoint sp4 = Database.setSavePoint();
        SavePoint sp5 = Database.setSavePoint();
        SavePoint sp6 = Database.setSavePoint();
    }
}