public class TriggerHelperForCustomCasee {
    public static void onInsertAndUpdate(List<Custom_Case__c> oldCase , Map<Id,Custom_Case__c> newCase){
        Set<Id> parentIds = new Set<Id>();
        if(oldCase!=null){
           for(Custom_Case__c casee : oldCase){
            if(casee.Tracker_Model__c !=null){
                parentIds.add(casee.Tracker_Model__c);
            }
        } 
        }
        
        if(newCase!=null){
            for(Custom_Case__c casee : newCase.values()){
                if(casee.Tracker_Model__c !=null){
                    parentIds.add(casee.Tracker_Model__c);
                }
            }
        }
		        
        List<Tracker_Model__c> accountsToUpdate = new List<Tracker_Model__c>();
        for (Tracker_Model__c acc : [SELECT Id, (SELECT Id FROM Custom_Cases__r) FROM Tracker_Model__c WHERE Id IN :parentIds]) {
            acc.Total_Cases__c = acc.Custom_Cases__r.size();  // Example rollup: count of related contacts
            accountsToUpdate.add(acc);
        }
        
        if (accountsToUpdate.size() > 0) {
        	update accountsToUpdate;
    	}
    }
    
    public static void onBeforeInsert(List<Custom_Case__c> newCase){
        for(Custom_Case__c a : newCase){
            a.Status__c = 'Open';
        }
    }
    
    public static void onBeforeUpdate(List<Custom_Case__c> oldCase , Map<Id,Custom_Case__c> newCase){
        for(Custom_Case__c casee : oldCase){
            if(casee.Status__c != newCase.get(casee.Id).Status__c){
                if(newCase.get(casee.Id).Resolution_Details__c == null){
                    newCase.get(casee.Id).addError('You cannot change status');
                }
            }
            
            if(casee.Resolution_Details__c != newCase.get(casee.Id).Resolution_Details__c){
                if(newCase.get(casee.Id).Resolution_Details__c != null){
                    newCase.get(casee.Id).Status__c = 'Resolved';
                }
            }
        }
    }
}