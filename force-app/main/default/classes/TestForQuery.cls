public class TestForQuery {
    public static void getRecords(){
       List<Batch__c> batches = [SELECT Course__r.Name,Course__r.Faculty_Name__r.Name From Batch__c];
        for(Batch__c a : batches){
            System.debug(a.Course__r.Faculty_Name__r.Name);
        }
    }
}