public with sharing class BulkPhoneEnquiryLeadsConvertion implements Database.Batchable<SObject>,Database.Stateful {
    public Integer failCount=0;
    public Integer totalLead =0;
    public  Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('SELECT Name,OwnerId FROM Lead WHERE LeadSource= \'Phone Inquiry\' AND isConverted = false');
    }

    public  void execute(Database.BatchableContext bc, List<Lead> leadList){
        List<Database.LeadConvert> listConvert = new List<Database.LeadConvert>();
        for(Lead a : leadList){
            Database.LeadConvert lc = new Database.LeadConvert();
            lc.setLeadId(a.Id);
            lc.setConvertedStatus('Closed - Converted');
            lc.ownerId = a.ownerId;
            lc.setOpportunityName(a.Name + ' -Converted');
            listConvert.add(lc);
        }
        System.debug(listConvert);
        Database.LeadConvertResult [] result = Database.convertLead(listConvert);
        totalLead = result.size(); 
        System.debug(result.size());
        for(Database.LeadConvertResult l : result){
            
            if(!l.isSuccess()){
                failCount++;
            }
        }
        
    }

    public  void finish(Database.BatchableContext bc){
        
        Messaging.SingleEmailMessage sm = new Messaging.SingleEmailMessage();
        List<String> email = new List<String>{'anmolbabel@cyntexa.com'};
        sm.toaddresses = email;
        sm.setSubject('Batch Jobs Completed');
        
        sm.plaintextbody = 'Total Number of Lead : ' + totalLead + ', Total Number of Lead Failed : ' + failCount + ', Batch Job Id : ' + bc.getJobId();
        
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{sm});

        System.debug('Done');
    }
}