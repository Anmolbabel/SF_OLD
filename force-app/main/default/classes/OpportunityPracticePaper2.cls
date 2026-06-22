public class OpportunityPracticePaper2 implements Database.Batchable<sObject>{
    
    public static Database.Querylocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('SELECT OverDue__c,OverDue_Days__c,CloseDate, StageName, Name ,Id FROM Opportunity WHERE CloseDate<TODAY AND StageName<> \'Closed Won\'');
        //return Database.getQueryLocator('SELECT AccountId,CloseDate, StageName, Name ,Id FROM Opportunity ');
    } 
    public static void execute(Database.BatchableContext bc, List<Opportunity> oppList){
        //Set<Id> accId = new Set<Id>();
        for(Opportunity o : oppList){
            System.debug(o.Name);
            o.OverDue__c = true;
            o.OverDue_Days__c = o.CloseDate.daysBetween(Date.today());
        }
        
        Database.update(oppList);
        
        
        
    }
    
    public static void finish (Database.BatchableContext bc){
        System.debug(bc.getJobId());
    }
}