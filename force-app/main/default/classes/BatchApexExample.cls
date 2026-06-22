public class BatchApexExample implements Database.Batchable<sObject>,Database.stateful {
	Integer Count =0;
    Database.SaveResult[] s = new List<Database.SaveResult>();
    public  Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('SELECT Name FROM Account');
	} 
    
    public  void execute(Database.BatchableContext bc , List<Account> accList){
        System.debug(accList.size());
        count+=accList.size();
        for(Account a : accList){
            a.Name += ' Batch';
        }
        s.addAll(Database.update(accList));
    }
    
    public  void finish(Database.BatchableContext bc){
        Messaging.SingleEmailMessage sm = new Messaging.SingleEmailMessage();
        AsyncApexJob a =[SELECT TotalJobItems FROM AsyncApexJob WHERE id = :bc.getJobId()];
        List<String> emailaddress = new List<String>{'anmolbabel@cyntexa.com'};
        sm.toaddresses = emailaddress;
        sm.setSubject('Batch Jobs Completed');
        sm.plaintextbody = 'Success : ' + count + 'Totaj Job Items  :'  + a.TotalJobItems ;
        for(Database.SaveResult sv : s){
            sm.plaintextbody+= sv.getId(); 	
        }
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{sm});
            
        System.debug('Total Records Processed : ' + count);
    }
}