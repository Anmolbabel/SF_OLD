public class TriggerHelperAssignCheck {
	
    public static void convertLeadMethod(List<Lead> leadList){
        List<Database.LeadConvert> convertList = new List<Database.LeadConvert>();
        
        for(Lead a : leadList){
            if(a.isConverted !=true){
                if(a.LeadSource == 'Phone Inquiry'){
                    Database.LeadConvert l = new Database.LeadConvert();
                    l.setLeadId(a.Id);
                    l.ownerId = a.OwnerId;
                    l.ConvertedStatus = 'Closed - Converted';
                    convertList.add(l);
                }
            }
            
            
        }
        Database.convertLead(convertList);
    }
    
    
    public static void createOpportunity(List<Contact> conList){
        Set<Id> AccountIdSet = new Set<Id>();
        
        for(Contact c : conList){
            AccountIdSet.add(c.AccountId);
        }
        
        List<AggregateResult> agList = [SELECT AccountId , Count(Id) cnt FROM Contact WHERE AccountId IN : AccountIdSet GROUP BY AccountId HAVING Count(Id)>2];
        
        List<Opportunity> toInsertOpp = new List<Opportunity>();
        Set<Id> oppAccountId = new Set<Id>();
        
        for(AggregateResult a : agList){
            If(Integer.ValueOf(a.get('cnt')) < 5 && Integer.ValueOf(a.get('cnt')) == 3 ){
                Opportunity o = new Opportunity();
                o.AccountId = (Id)a.get('AccountId');
                o.Name = 'Test Opp';
                o.StageName = 'Prospecting';
                o.CloseDate = Date.newInstance(2024,12,02);
                o.Check_For_Opp__c = true;
                toInsertOpp.add(o);
            }else{
                oppAccountId.add((Id) a.get('AccountId'));
            }
        }
        if(!toInsertOpp.isEmpty()){
            Database.insert(toInsertOpp);
        }
        
        if(!OppAccountId.isEmpty()){
            List<Opportunity> oppList = [SELECT StageName,Check_For_Opp__c FROM Opportunity WHERE Check_For_Opp__c = true AND AccountId IN : oppAccountId];
            
            for(Opportunity o : oppList){
                o.StageName  = 'Closed - Won';
            }
            if(!oppList.isEmpty()){
                Database.update(oppList);
            }
        }
    }
}