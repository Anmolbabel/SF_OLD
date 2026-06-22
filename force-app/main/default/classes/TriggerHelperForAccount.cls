public class TriggerHelperForAccount {
    
    public static void amountUpdationOnInsertion(List<Account> acc){
        List<Id> accountParentId = new List<Id>();
        
        for(Account a : acc){
            if(a.ParentId !=null){
                accountParentId.add(a.ParentId);
            }
        }
        List<Account> parentAccount = [SELECT Id,Total_Amount__c FROM Account WHERE Id IN : accountParentId];
        Map<Id,Account> parentAccountMap = new Map<Id,Account>();
        for(Account a : parentAccount){
            parentAccountMap.put(a.Id,a);
        }
        
        for(Account a : acc){
            if(a.ParentId!=null){
                Account parent = parentAccountMap.get(a.ParentId);
                if(parent.Total_Amount__c == null){
                    parent.Total_Amount__c = a.Total_Amount__c + a.Amount__c;
                }else{
                    parent.Total_Amount__c += a.Total_Amount__c + a.Amount__c;
                }
            }
        }
        Database.update(parentAccountMap.Values());
    }
    
    public static void amountUpdationOnAmountUpdation(List<Account> newAccount , Map<Id,Account> oldAccountMap){
        List<Id> parentChangeId = new List<Id>();
        List<Id> amountChangeId = new List<Id>();
        List<Account> toUpdate = new List<Account>();
        for(Account a : newAccount){
            if(a.ParentId!=null){
                if(a.ParentId != oldAccountMap.get(a.Id).ParentId){
                	parentChangeId.add(a.ParentId);
                	parentChangeId.add(oldAccountMap.get(a.Id).ParentId);
            	}else if(a.Amount__c != oldAccountMap.get(a.Id).Amount__c || a.Total_Amount__c != oldAccountMap.get(a.Id).Total_Amount__c){
                	amountChangeId.add(a.ParentId);      
            	}
            }
            
        }
        
        if(!amountChangeId.isEmpty()){
            System.debug(amountChangeId);
            List<Account> amountChange = [SELECT Total_Amount__c, Id FROM Account WHERE ID IN : amountChangeId];
            Map<Id,Account> amountChangeMap = new Map<Id,Account>();
            for(Account a : amountChange){
                amountChangeMap.put(a.Id,a);
            }
            for(Account a : newAccount){
                Account amountChn = amountChangeMap.get(a.ParentId);
                amountChn.Total_Amount__c += a.Amount__c + a.Total_Amount__c - oldAccountMap.get(a.Id).Amount__c - oldAccountMap.get(a.Id).Total_Amount__c;
            }
            toUpdate.addAll(amountChangeMap.Values());
        }
        
        if(!parentChangeId.isEmpty()){
            List<Account> parentChangeAccounts = [SELECT Total_Amount__c FROM Account WHERE Id IN : parentChangeId];
            Map<Id,Account> parentChangeMap = new Map<Id,Account>();
            for(Account a : parentChangeAccounts){
                parentChangeMap.put(a.Id,a);
            }
            for(Account a : newAccount){
                Account newParent = parentChangeMap.get(a.ParentId);
                if(parentChangeMap.get(oldAccountMap.get(a.Id).ParentId) != null){
                    Account oldParent = parentChangeMap.get(oldAccountMap.get(a.Id).ParentId);
                    oldParent.Total_Amount__c =oldParent.Total_Amount__c  - oldAccountMap.get(a.Id).Amount__c - oldAccountMap.get(a.Id).Total_Amount__c;
                }
                if(a.ParentId != null){
                    if(newParent.Total_Amount__c ==null){
                    	newParent.Total_Amount__c = a.Amount__c + a.Total_Amount__c;
                	}else{
                    	newParent.Total_Amount__c += a.Amount__c + a.Total_Amount__c;
                	}
                }
                
                 
            }
            
            toUpdate.addAll(parentChangeMap.Values());
        }
        
        Database.update(toUpdate);
    }
    
    public static void amountUpdationOnDeletion(List<Account> acc){
        List<Id> accountParentId = new List<Id>();
        
        for(Account a : acc){
            if(a.ParentId !=null){
                accountParentId.add(a.ParentId);
            }
        }
        List<Account> parentAccount = [SELECT Id,Total_Amount__c FROM Account WHERE Id IN : accountParentId];
        Map<Id,Account> parentAccountMap = new Map<Id,Account>();
        for(Account a : parentAccount){
            parentAccountMap.put(a.Id,a);
        }
        
        for(Account a : acc){
            if(a.ParentId!=null){
                Account parent = parentAccountMap.get(a.ParentId);
                parent.Total_Amount__c = parent.Total_Amount__c - a.Total_Amount__c - a.Amount__c;
            }
        }
        Database.update(parentAccountMap.Values());
    } 

}