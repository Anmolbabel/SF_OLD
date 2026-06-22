public class SOQLAssignment {
    public static void test(String courseName,Integer fee1,Integer fee2){
        /*
       List<Account> l = [SELECT Name , (SELECT Id from Opportunities), (SELECT firstName from Contacts), (SELECT CreatedBy.Name from Notes ) from Account];
        System.debug(l);
        
        List<String> names = new List<String>{'John','Jack','Will','David'};
        List<Student__c> l =[SELECT Name from Student__c Where Registration_Date__c = THIS_QUARTER AND Student_Name__c IN :names];
        System.debug(l);
        
        
        List<Student__c> l  = [SELECT Name FROM Student__c WHERE Course_Opted__c = :courseName AND Total_Fee_Deposited__c> :fee1 AND Total_Fee_Deposited__c < :fee2];
        System.debug(l);
        */
        Integer a = 2026;
        String id = UserInfo.getCurrentUvid();
        //List<List<sObject>> l = [FIND 'Test' in All Fields RETURNING Account(Name WHERE OwnerId = : id),Opportunity(CloseDate WHERE Fiscal_Year(CloseDate) = :a)];
        //System.debug(l);
        System.debug(id);
        
       // String id = UserInfo.getUserId();
       // List<AggregateResult> l2 = [SELECT Sum(Amount),Fiscal_Year(CloseDate) from Opportunity where StageName ='Closed Won'AND Owner.Name = 'OrgFarm EPIC'  Group By Fiscal_Year(CloseDate)];
        //System.debug(l2);
    }   
}