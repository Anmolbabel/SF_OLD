public class ForTrigger {
    
    public static void test(){
        /*
        Account a = [SELECT Id from Account WHERE Id = '001fj00000gIGMMAA4'];
        Integer count = [SELECT Count() from Opportunity WHERE AccountId = :a.Id AND StageName = 'Negotiation/Review'];
        System.debug(count);
		*/
        Bank_Account__c bA = [SELECT Branch__r.Bank__r.Id from Bank_Account__c WHERE  Id = 'a06fj0000092eSPAAY'];
        Bank__c b = [SELECT TotalBankAccounts__c , Id FROM Bank__c WHERE Id =: ba.Branch__r.Bank__r.Id];
        System.debug(b.TotalBankAccounts__c);
    }
    
    public static void testForMerge(){
        Account new1 = [SELECT Name From Account WHERE Id = '001fj00000gIGMMAA4'];
        Account old = [SELECT Name From Account WHERE Id = '001fj00000gIGMLAA4'];
        Database.MergeResult s = Database.merge(old,new1);
        if(s.isSuccess()){
            System.debug('Success');
        }else{
            System.debug('Failed');
        }
    }
    
	public static void opportunityCreationOnAccountUpdationANDInsertion2(){
        List<Id> accId = new List<Id> {'001fj00000goUIrAAM', '001fj00000gIGMLAA4'};
            
        Map<Id,Account> map1 = new Map<Id,Account>();
        List<AggregateResult> agr = [SELECT AccountId  FROM Opportunity WHERE AccountId IN :accId  GROUP BY AccountId HAVING  Count(Id)<1];
        
        For(AggregateResult ag : agr){
            System.debug(ag.get('AccountId'));
        }
        System.debug(agr);
    	/*
        List<Opportunity> l = new List<Opportunity>();
        for(AggregateResult ag : agr){
            if((Integer)ag.get('sum')<1){
                Account a = newAccount.get((Id)ag.get('AccountId'));
                Opportunity o =new Opportunity(Name = 'First Opportunity-' + a.Name, StageName = 'Negotiation/Review',CloseDate=Date.newInstance(2025, 12, 1),AccountId= a.Id);
                l.add(o);
            }
            
        }
        Database.insert(l);
	*/
   }
}