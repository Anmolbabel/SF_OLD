public class OpportunityTriggerHelperForPrac2 {
    public static void updateAccount(Map<Id,Opportunity> oppMap,List<Opportunity> oppList){
        Set<Id> accId = new Set<Id>();
        
        //List<Account> accList = [SELECT Total_Number_Of_Overdue__c,Closed_Opportunities__c,Id FROM Account WHERE Id IN : accId];
        for(Opportunity o : oppList){
            if(o.AccountId!=null){
				if(o.StageName != oppMap.get(o.Id).StageName && (o.StageName == 'Closed Won' || o.StageName == 'Closed Lost' )){
					accId.add(o.AccountId);
            	}else if(o.OverDue__c != oppMap.get(o.Id).OverDue__c && o.OverDue__c == true){
                	accId.add(o.AccountId);
            		}
            }
            
        }
        
        List<AggregateResult> oppAg = [SELECT AccountId,Count(Id) cnt FROM Opportunity WHERE isClosed= true AND AccountId IN : accId Group By AccountId];
        List<AggregateResult> oppAg2 = [SELECT AccountId,Count(Id) cnt FROM Opportunity WHERE isClosed= false AND OverDue__c = true AND AccountId IN : accId Group By AccountId];
        
        //List<Account> accList = [SELECT Total_Number_Of_Overdue__c,Closed_Opportunities__c,Id FROM Account WHERE Id IN : accId];
        List<Account> accList = new List<Account>();
        Set<Id> closedId = new Set<Id>();
        Map<Id,Account> accMap = new Map<Id,Account>();
        for(Id id2 : accId){
            Account a = new Account(Id = id2,Closed_Opportunities__c =0,Total_Number_Of_OverDue__c =0);
            accMap.put(id2,a);
        }
        
        
        for(AggregateResult ag : oppAg){
            Account a = accMap.get((Id)ag.get('AccountId'));
            a.Closed_Opportunities__c = (Decimal) ag.get('cnt');
            //Account a = new Account(Id =(Id) ag.get('AccountId'),Closed_Opportunities__c =(Decimal) ag.get('cnt'));
            System.debug('Account -->' + a);
            System.debug('Account In Map ---> '+ accMap.get((Id)ag.get('AccountId')));
            
        }
        
        for(AggregateResult ag : oppAg2){
            Account a = accMap.get((Id)ag.get('AccountId'));
			a.Total_Number_Of_OverDue__c =(Decimal) ag.get('cnt');
            System.debug('Account -->' +a);
            System.debug('Account In Map ---> '+ accMap.get((Id)ag.get('AccountId')));
            
        }
        
        // If i was following the below code then i was getting an error of duplicate record id found.
        /*
        for(Id id2 : accId){
            if(!closedId.contains(id2)){
                Account a = new Account(Id = id2,Closed_Opportunities__c =0);
                accList.add(a);
            }
            
            if(!overDueId.contains(id2)){
                Account a = new Account(Id = id2,Total_Number_Of_OverDue__c =0);
                accList.add(a);
            }
        }
		*/
        
        Database.update(accMap.Values());
        
    }
}