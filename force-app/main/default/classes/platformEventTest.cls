public class platformEventTest {
    public static void test(){
        Test__e t =new Test__e(TestNumber__c = 123);
        Database.SaveResult sr = EventBus.publish(t);
        System.debug(sr);
    }

}