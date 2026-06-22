public with sharing class TriggerHelper1 {
   public static void opportunityCreationOnAccountUpdationANDInsertion(List<Account> newAccount){
        List<Opportunity> l = new List<Opportunity>();
        for(Account a : newAccount){
            Integer count = [SELECT Count() from Opportunity WHERE AccountId= :a.Id];
            if(count<1){
                Opportunity o =new Opportunity(Name = 'First Opportunity-' + a.Name, StageName = 'Negotiation/Review',CloseDate=Date.newInstance(2025, 12, 1),AccountId=a.Id);
                l.add(o);
            }
            
        }
        Database.insert(l);
   }

   public static void preventDeletionOfAccount(List<Account> newAccount){
        for(Account a : newAccount){
            
            Integer count = [SELECT Count() from Opportunity WHERE AccountId = :a.Id AND StageName = 'Prospecting'];
            if(count > 0 && a!=null){
                a.addError('Cannot Delete this Account beacause it has an open Opportunities related to it.');
            }
        }
   }

   public static void leadConversionOnLeadInsertion(List<Lead> newLead){

   }

    public static void UpdationOfTotalBankAccountsOnBank(List<Bank_Account__c> newBankAccount){
        List<Bank__c> l = new List<Bank__c>();
        for(Bank_Account__c ba : newBankAccount){
            Branch__c b = [SELECT  Id,Bank__r.Id FROM Branch__c WHERE Id = :ba.Branch__c];
           	Bank__c b1 = [SELECT TotalBankAccounts__c, Id FROM Bank__c WHERE Id = :b.Bank__r.Id];
            b1.TotalBankAccounts__c +=1;
            l.add(b1);
            
            
            
        }
      if(!l.isEmpty()){
           Database.update(l);
      }
        
   }

   public static void preventDeletionOfAccountHavingTransaction(List<Bank_Account__c> accs){
        for(Bank_Account__c ba : accs){
            Integer count = [SELECT Count() from Transaction__c WHERE Bank_Account__r.Id=:ba.Id ];
            if(count>0){
                ba.addError('Cannot Delete Bank Account Which have Transactions');
            }
        }
   }

   public static void updateStatusOfAllBankAccount(List<Branch__c> newBranches , Map<Id,Branch__c> oldBranches){
        List<Bank_Account__c> bankAcccounts = new List<Bank_Account__c>();
        for(Branch__c br : newBranches){
            Branch__c oldBr = oldBranches.get(br.Id);
            if(br.isActive__c == 'Inactive' && (br.isActive__c != oldBr.isActive__c)){
                List<Bank_Account__c> bA = [SELECT Id,isActive__c FROM Bank_Account__c WHERE isActive__c = 'Active' AND Branch__r.Id = :br.Id];
                for(Bank_Account__c acc : bA){
                    acc.isActive__c = 'Inactive';
                }
                bankAcccounts.addAll(bA);
            }
        }
        Database.update(bankAcccounts);
   }
   // Q7
   public static void preventCreationOfCases(List<Case> newCases){
        for(Case c : newCases){
            Integer count = [SELECT Count() FROM Case WHERE OwnerId = :c.OwnerId AND IsClosed = false];
            if(count>2){
                c.addError('You cannot create this Case. You already have more than 2 open cases!');
            }
        }
   }
	
    
    //Q2
    public static void updationOfAverageTransactionAmountOnBank2(List<Transaction__c> newTran){
        Map<Id,Bank__c> bankMap = new Map<Id,Bank__c>();
        Map<Id,List<Transaction__c>> bankTranMap = new Map<Id,List<Transaction__c>>();
        Integer count =0;
        Decimal Amount =0;
        for(Transaction__c t : newTran){
            if(t.Deposit_Amount__c >0){
                Bank_Account__c b= [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id = :t.Bank_Account__c];
                if(!bankMap.containsKey(b.Branch__r.Bank__r.Id)){
                    Bank__c bank = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c];
                    bankMap.put(bank.Id,bank);
                    bankTranMap.put(bank.Id,new List<Transaction__c>{t});
                }else{
                    bankTranMap.get(b.Branch__r.Bank__r.Id).add(t);
                }
            }
        }

        for(Id id : bankTranMap.keySet()){
            count = [SELECT Count() FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id = :id AND Deposit_Amount__c>0];
            List<AggregateResult> ar1= [SELECT SUM(Deposit_Amount__c) dAC FROM Transaction__c  WHERE Bank_Account__r.Branch__r.Bank__r.Id = :id AND Deposit_Amount__c>0];
            Amount = (Decimal)ar1.get(0).get('dAC');
            for(Transaction__c t : bankTranMap.get(id)){
                Amount+=t.Deposit_Amount__c;
                count++;
            }
            bankMap.get(id).Average_Transaction_Amount__c = Amount;
        }
		
        List<Bank__c> banks = bankMap.values();
        Database.update(banks);
        
        
        
   }
    
    public static void updationOfAverageTransactionAmountOnBank(List<Transaction__c> newTran){
        Map<Id,Bank__c> bankMap = new Map<Id,Bank__c>();
        Integer count =0;
        Decimal Amount =0;
        for(Transaction__c t : newTran){
            if(t.Deposit_Amount__c >0){
                Bank_Account__c b= [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id = :t.Bank_Account__c];
                AggregateResult ar1= [SELECT SUM(Deposit_Amount__c) dAC FROM Transaction__c  WHERE Bank_Account__r.Branch__r.Bank__r.Id = :b.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                count = [SELECT Count() FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id = :b.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                Amount = (decimal)ar1.get('dAC');
                if(!bankMap.containsKey(b.Branch__r.Bank__r.Id)){
                    Bank__c bank = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id = :b.Branch__r.Bank__r.Id];
                    bank.Average_Transaction_Amount__c = Amount/count;
                    bankMap.put(bank.Id,bank);

                }
            }
        }
        List<Bank__c> banks = bankMap.values();

        Database.update(banks);
   }
    
    public static void updationOfAverageTransactionAmountOnUpdate(List<Transaction__c> newTran,Map<Id,Transaction__c> oldTran){
        Map<Id,Bank__c> bankMap = new Map<Id,Bank__c>();
        Decimal Amount=0;
        Integer count=0;
        for(Transaction__c t : newTran){
            if(t.Deposit_Amount__c != oldTran.get(t.Id).Deposit_Amount__c){
                Bank_Account__c b= [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id = :t.Bank_Account__c];
                AggregateResult ar1= [SELECT SUM(Deposit_Amount__c) dAC FROM Transaction__c  WHERE Bank_Account__r.Branch__r.Bank__r.Id = :b.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                count = [SELECT Count() FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id = :b.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                Amount = (decimal)ar1.get('dAC');
              	if(!bankMap.containsKey(b.Branch__r.Bank__r.Id)){
                    Bank__c bank = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id = :b.Branch__r.Bank__r.Id];
                    bank.Average_Transaction_Amount__c = Amount/count;
                    bankMap.put(bank.Id,bank);
                }
            }
            
            if(t.Bank_Account__c != oldTran.get(t.Id).Bank_Account__c){
                Bank_Account__c newBank= [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id = :t.Bank_Account__c];
                AggregateResult ar1= [SELECT SUM(Deposit_Amount__c) dAC FROM Transaction__c  WHERE Bank_Account__r.Branch__r.Bank__r.Id = :newBank.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                count = [SELECT Count() FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id = :newBank.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                Amount = (decimal)ar1.get('dAC');
              	if(!bankMap.containsKey(newBank.Branch__r.Bank__r.Id)){
                    Bank__c bank = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id = :newBank.Branch__r.Bank__r.Id];
                    bank.Average_Transaction_Amount__c = Amount/count;
                    bankMap.put(bank.Id,bank);
                }
                
                Bank_Account__c oldBank= [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id = :oldTran.get(t.Id).Bank_Account__c];
                ar1= [SELECT SUM(Deposit_Amount__c) dAC FROM Transaction__c  WHERE Bank_Account__r.Branch__r.Bank__r.Id = :oldBank.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                count = [SELECT Count() FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id = :oldBank.Branch__r.Bank__r.Id AND Deposit_Amount__c>0];
                Amount = (decimal)ar1.get('dAC');
              	if(!bankMap.containsKey(oldBank.Branch__r.Bank__r.Id)){
                    Bank__c bank = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id = :oldBank.Branch__r.Bank__r.Id];
                    bank.Average_Transaction_Amount__c = Amount/count;
                    bankMap.put(bank.Id,bank);
                }
            }
        }
        
        List<Bank__c> banks = bankMap.Values();
        Database.update(banks);
        
    }
    
    public static void creationOfBackupAccountWhenDeleted(List<Account> acc){
        List<Account_Backup__c> backupAccount = new List<Account_Backup__c>();

        for(Account a : acc){
            if(a.MasterRecordId != null){
                Account_Backup__c backup = new Account_Backup__c();
                backup.Name = a.Name;
                backup.Phone__c = a.Phone;
                backupAccount.add(backup);
            }
        }

        Database.insert(backupAccount);
   }
    
    public static void preventUpdationOfStageNameInOpportunity(List<Opportunity> newOpp , Map<Id,Opportunity> oldOpp){
        List<Opportunity> oppToUpdate = new List<Opportunity>();

        for(Opportunity o : newOpp){
            if(o.StageName != oldOpp.get(o.Id).StageName){
                Integer count = [SELECT Count() FROM Task WHERE WhatId = :o.Id];
                if(count>0){
                    o.addError('You can\'t change the stage until any task is related to it');
                }
            }
        }
        
   }
    
    public static void onAdditionOfProductToOpportunity(List<OpportunityLineItem> newOpp){
    List<OpportunityLineItem> updateOpp = new List<OpportunityLineItem>();
    for(OpportunityLineItem o : newOpp){
        if(o.UnitPrice <= 1000){
            o.addError('Product Price Should be greater than INR 1000');
        }else{
            Product2 p = [SELECT Description FROM Product2 WHERE Id = :o.Product2Id];
            o.Description = p.Description;
            
        }
    }
    if(!updateOpp.isEmpty())
    Database.update(updateOpp);
   }
    
    
    //-----------------------------------------------------------------------
    
    public static void opportunityCreationOnAccountUpdationANDInsertion2(Map<Id,Account> newAccount){
        Map<Id,Account> clonedAccount = newAccount.clone();
        List<AggregateResult> agr = [SELECT AccountId,Count(Id)  FROM Opportunity WHERE AccountId IN :newAccount.keySet() GROUP BY AccountId];
        List<Opportunity> l = new List<Opportunity>();
        for(AggregateResult ag : agr){
            clonedAccount.remove((id)ag.get('AccountId'));
        }
        
        for(String id : clonedAccount.keySet()){
			Opportunity o =new Opportunity(Name = 'First Opportunity-' + clonedAccount.get(id).Name, StageName = 'Negotiation/Review',CloseDate=Date.newInstance(2025, 12, 1),AccountId = (Id)id);
			l.add(o);
            
        }
        Database.insert(l);
   }
    
    public static void preventDeletionOfAccount2(Map<Id,Account> newAccount){
        List<AggregateResult> agr = [SELECT AccountId ,Count(Id) sum FROM Opportunity WHERE AccountId IN :newAccount.keySet() AND StageName = 'Prospecting'  GROUP BY AccountId ];
        for(AggregateResult ag : agr){
            Account a  = newAccount.get((Id)ag.get('AccountId'));
            a.addError('Cannot Delete this Account beacause it has an open Opportunities related to it.');
        }
   }
    
    public static void UpdationOfTotalBankAccountsOnBank2(List<Bank_Account__c> newBankAccount){
        Map<Id,Id> branchId = new Map<Id,Id>();
        List<Bank__c> l = new List<Bank__c>();
        for(Bank_Account__c ba : newBankAccount){
            branchId.put(ba.Branch__c , ba.Branch__c);     
        }
        
        List<Branch__c> b = [SELECT  Id,Bank__r.Id FROM Branch__c WHERE Id = :branchId.keySet()];
        Map<Id,Id> bankID=new Map<Id,Id>();
        for(Branch__c br : b){
            bankId.put(br.Bank__r.Id,br.Bank__r.Id);
        }
		List <Bank__c> b1 = [SELECT TotalBankAccounts__c, Id FROM Bank__c WHERE Id = :bankId.keySet()];
        for(Bank__c bank : b1){
            if(bank.TotalBankAccounts__c == null){
                bank.TotalBankAccounts__c =1;
            }else{
                bank.TotalBankAccounts__c +=1;
            }
            
			l.add(bank);
        }
		
      if(!l.isEmpty()){
           Database.update(l);
      }
        
   }
    
    public static void preventDeletionOfAccountHavingTransaction2(Map<Id,Bank_Account__c> accs){
        List<AggregateResult> agr = [SELECT Bank_Account__r.Id accId,Count(Id) from Transaction__c WHERE Bank_Account__r.Id IN :accs.keySet()  GROUP BY Bank_Account__r.Id];
        for(AggregateResult ag : agr){
            Bank_Account__c ba = accs.get((Id)ag.get('accId'));
            ba.addError('Cannot Delete Bank Account Which have Transactions');
        }
   }

   public static void updateStatusOfAllBankAccount2(List<Branch__c> newBranches , Map<Id,Branch__c> oldBranches){
       
        List<Bank_Account__c> bankAccounts = [SELECT Id,isActive__c,Branch__r.Id FROM Bank_Account__c WHERE isActive__c = 'Active' AND Branch__r.Id IN :oldBranches.keySet()] ;
        for(Branch__c br : newBranches){
            Branch__c oldBr = oldBranches.get(br.Id);
            if(br.isActive__c == 'Inactive' && (br.isActive__c != oldBr.isActive__c)){
                for(Bank_Account__c ba : bankAccounts){
                    if(ba.Branch__r.Id == br.Id){
                        ba.isActive__c = 'Inactive';
                    }
                }
            }
        }
        Database.update(bankAccounts);
   }
    
    public static void preventCreationOfCases2(List<Case> newCases){
        List<Id> ownerId =new List<Id>();
        for(Case c : newCases){
            ownerId.add(c.OwnerId);
        }
        List<AggregateResult> agr = [SELECT Count(Id) cnt,OwnerId FROM Case WHERE OwnerId IN :ownerId AND IsClosed = false GROUP BY OwnerID];
        for(AggregateResult ag : agr){
			if((Integer)ag.get('cnt')>2){
                for(Case c : newCases){
                    if(c.OwnerId == (Id)ag.get('OwnerId')){
                        c.addError('You cannot create this Case. You already have more than 2 open cases!');
                    }
                }
            }
        }
   }
    
    public static void duplicateOpportunity(List<Opportunity> newOpp ){
        Set<Id> accId = new Set<Id>();
        List<String> nameOfOpp = new List<String>();

        for(Opportunity o : newOpp){
            accId.add(o.AccountId);
            nameOfOpp.add(o.Name);
        }
		
        List<Opportunity> updateOpp = [SELECT Id,AccountId,Name FROM Opportunity WHERE Name IN :nameOfOpp AND AccountId IN:accId];
        for(Opportunity o: updateOpp){
            for(Opportunity new1 : newOpp){
                if(o.Name == new1.Name){
                     new1.Name += ' Duplicate Opportunity';
               }
            }
           
        }
   }
    
    public static void checkOpportunityDuplicacy(List<Opportunity> oppList){
       // check for same name in existing opp for that account &&
       //stored id of account of trig. opp 
       Set<Id> accountIds = new Set<Id>();

       for(Opportunity op : oppList){
            accountIds.add(op.AccountId);
        }

       // find existing opp for trig accounts.
       List<Opportunity> existingOppForAccount = [SELECT ID, Name , AccountId  FROM Opportunity WHERE AccountId IN :accountIds WITH SECURITY_ENFORCED ];
       Map<Id, Set<String>> existingOppMap = new Map<Id, Set<String>>();

       for (Opportunity opp : existingOppForAccount) {
            if(!existingOppMap.containsKey(opp.AccountId)){
                existingOppMap.put(opp.AccountId, new Set<String>());
            }
            existingOppMap.get(opp.AccountId).add(opp.Name);
       }

       for(Opportunity newOpp : oppList){
            Set<String> oldNames = existingOppMap.get(newOpp.AccountId);
            if(oldNames!=null && oldNames.contains(newOpp.Name)){
                newOpp.Name = newOpp.Name + ' Duplicate Opportunity';
            }
        }
    }
    
    public static void updationOfAverageTransactionAmountOnUpdate2(List<Transaction__c> newTran,List<Transaction__c> oldTran){
        Map<Id,Bank__c> bankMap = new Map<Id,Bank__c>();
        Map<Id,Bank__c> oldBankMap = new Map<Id,Bank__c>();
        List<Id> bankAccountId =new List<Id>();
        List<Id> oldBankAccountId = new List<Id>();
        List<Id> bankId = new List<Id>();
        List<Id> oldBankId = new List<Id>();
        Map<Id,Transaction__c > oldTranMap = new Map<Id,Transaction__c>();
        if(oldTran!=null){
            for(Transaction__c t : oldTran){
                if(!oldTranMap.containsKey(t.id)){
                oldTranMap.put(t.id,t);
            	}
        	}
        }
        
         for(Transaction__c t : newTran){
            if(!oldTranMap.isEmpty()){
                if(oldTranMap.get(t.id).Deposit_Amount__c != t.Deposit_Amount__c ){
                bankAccountId.add(t.Bank_Account__c);
            }
            if(oldTranMap.get(t.id).Bank_Account__c != t.Bank_Account__c && oldTranMap.get(t.id)!=null){
                oldBankAccountId.add(t.Bank_Account__c);
                bankAccountId.add(t.Bank_Account__c);
            }
            }else{
                bankAccountId.add(t.Bank_Account__c);
            }
            
            
        }
        List<Bank_Account__c> oldBankAccounts = new List<Bank_Account__c>();
        List<Bank__c> oldBanks = new List<Bank__c>();
        if(!oldBankAccountId.isEmpty()){
            oldBankAccounts = [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id IN :oldBankAccountId];
            for(Bank_Account__c ba : oldBankAccounts){
                oldBankId.add(ba.Branch__r.Bank__r.Id);
            }
            oldBanks = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id IN :oldBankId];
            for(Bank__c b : oldBanks){
            if(!oldBankMap.containsKey(b.Id)){
                oldBankMap.put(b.Id,b);
            	}
                
        	}
            List<AggregateResult> agr = [SELECT AVG(Deposit_Amount__c) dAC,Bank_Account__r.Branch__r.Bank__r.Id bId FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id IN :oldBankId AND Deposit_Amount__c > 0 GROUP BY Bank_Account__r.Branch__r.Bank__r.Id];
        	for(AggregateResult ag : agr){
            	Bank__c b = oldBankMap.get((Id) ag.get('bId'));
            	b.Average_Transaction_Amount__c = (Decimal)ag.get('dAC');
        	}
        }
        
        List<Bank_Account__c> bankAccounts = [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id IN :bankAccountId];
        for(Bank_Account__c ba : bankAccounts){
            bankId.add(ba.Branch__r.Bank__r.Id);
        }
        List<Bank__c> banks = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id IN :bankId];
        for(Bank__c b : banks){
            if(!bankMap.containsKey(b.Id)){
                bankMap.put(b.Id,b);
            }
        }
        List<AggregateResult> agr = [SELECT AVG(Deposit_Amount__c) dAC,Bank_Account__r.Branch__r.Bank__r.Id bId FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id IN :bankId AND Deposit_Amount__c > 0 GROUP BY Bank_Account__r.Branch__r.Bank__r.Id];
        for(AggregateResult ag : agr){
            
            Bank__c b = bankMap.get((Id) ag.get('bId'));
            b.Average_Transaction_Amount__c = (Decimal)ag.get('dAC');
        }
		
        
        
        Database.update(bankMap.Values());
        if(!oldBankMap.isEmpty()){
            Database.update(oldBankMap.Values());
        }
        
        
        
        
    }
    
    
    public static void creationOfBackupAccountWhenDeleted2(List<Account> acc){
        List<Account_Backup__c> backupAccount = new List<Account_Backup__c>();

        for(Account a : acc){
            if(a.MasterRecordId != null){
                Account_Backup__c backup = new Account_Backup__c();
                backup.Name = a.Name;
                backup.Phone__c = a.Phone;
                backupAccount.add(backup);
            }
        }

        Database.insert(backupAccount);
   }
    
    public static void preventUpdationOfStageNameInOpportunity2(List<Opportunity> newOpp , Map<Id,Opportunity> oldOpp){
        List<Opportunity> oppToUpdate = new List<Opportunity>();
        List<Id> oppId = new List<Id>();
        Map<Id,Opportunity> newOppMap = new Map<Id,Opportunity>();
        for(Opportunity o : newOpp){
            oppId.add(o.Id);
            newOppMap.put(o.Id,o);
        }
		List<AggregateResult> agr = [SELECT WhatId,Count(Id) cnt FROM Task WHERE WhatId IN :oppId GROUP BY WhatId];
        
        for(AggregateResult ag : agr){
            if(newOppMap.get((Id)ag.get('WhatId')).StageName != oldOpp.get((Id)ag.get('WhatId')).StageName ){
                if((Integer)ag.get('cnt') > 0){
                    newOppMap.get((Id)ag.get('WhatId')).addError('You can\'t change the stage until any task is related to it');
                }
            }
        } 
   }
    
    public static void onAdditionOfProductToOpportunity2(List<OpportunityLineItem> newOpp){
		List<OpportunityLineItem> updateOpp = new List<OpportunityLineItem>();
		List<Id> ProductId = new List<Id>();
    	for(OpportunityLineItem o : newOpp){
        	if(o.UnitPrice <= 1000){
            	o.addError('Product Price Should be greater than INR 1000');
        	}else{
                ProductId.add(o.Product2Id);
                updateOpp.add(o);
        	}
    	}
        
        List<Product2> products = [SELECT Id,Description FROM Product2 WHERE Id IN :ProductId];
		Map<Id,Product2> productMap = new Map<Id,Product2>();
        for(Product2 p : products){
			productMap.put(p.Id,p);
		}
		for(OpportunityLineItem o : updateOpp){
            Product2 p = productMap.get(o.Product2Id);
			o.Description = productMap.get(o.Product2Id).Description;
		}
    	
   	}
    
    public static void updationOfAverageTransactionAmountOnUpdate3(List<Transaction__c> newTran,List<Transaction__c> oldTran){
        Map<Id,Bank__c> bankMap = new Map<Id,Bank__c>();
        List<Id> bankAccountId =new List<Id>();
        List<Id> oldBankAccountId = new List<Id>();
        List<Id> bankId = new List<Id>();
        List<Id> oldBankId = new List<Id>();
        Map<Id,Transaction__c > oldTranMap = new Map<Id,Transaction__c>();
        if(oldTran!=null){
            for(Transaction__c t : oldTran){
                if(!oldTranMap.containsKey(t.id)){
                oldTranMap.put(t.id,t);
            	}}}
         for(Transaction__c t : newTran){
            if(!oldTranMap.isEmpty()){
                if(oldTranMap.get(t.id).Deposit_Amount__c != t.Deposit_Amount__c ){
                bankAccountId.add(t.Bank_Account__c);
            }
            if(oldTranMap.get(t.id).Bank_Account__c != t.Bank_Account__c && oldTranMap.get(t.id)!=null){
                oldBankAccountId.add(oldTranMap.get(t.id).Bank_Account__c);
                bankAccountId.add(t.Bank_Account__c);
            }
            }else{
                bankAccountId.add(t.Bank_Account__c);
            }  
        }
        List<Bank_Account__c> oldBankAccounts = new List<Bank_Account__c>();
        List<Bank__c> oldBanks = new List<Bank__c>();
        if(!oldBankAccountId.isEmpty()){
            oldBankAccounts = [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id IN :oldBankAccountId WITH SECURITY_ENFORCED];
            for(Bank_Account__c ba : oldBankAccounts){
                oldBankId.add(ba.Branch__r.Bank__r.Id);
            }
            oldBanks = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id IN :oldBankId WITH SECURITY_ENFORCED]; 
            
        }
        List<Bank_Account__c> bankAccounts = [SELECT Branch__r.Bank__r.Id FROM Bank_Account__c WHERE Id IN :bankAccountId WITH SECURITY_ENFORCED];
        for(Bank_Account__c ba : bankAccounts){
            bankId.add(ba.Branch__r.Bank__r.Id);
        }
        List<Bank__c> banks = [SELECT Id,Average_Transaction_Amount__c FROM Bank__c WHERE Id IN :bankId WITH SECURITY_ENFORCED];
        if(!oldBanks.isEmpty()){
            banks.addAll(oldBanks);
        }
        for(Bank__c b : banks){
            if(!bankMap.containsKey(b.Id)){
                bankMap.put(b.Id,b);
            }
        }
        List<AggregateResult> agr = [SELECT AVG(Deposit_Amount__c) dAC,Bank_Account__r.Branch__r.Bank__r.Id bId FROM Transaction__c WHERE Bank_Account__r.Branch__r.Bank__r.Id IN :bankMap.keySet() AND Deposit_Amount__c > 0 WITH SECURITY_ENFORCED GROUP BY Bank_Account__r.Branch__r.Bank__r.Id];
        for(AggregateResult ag : agr){
            Bank__c b = bankMap.get((Id) ag.get('bId'));
            b.Average_Transaction_Amount__c = (Decimal)ag.get('dAC');
        }
        
            
        if(Schema.sObjectType.Bank__c.isUpdateable() && !bankMap.isEmpty()){
            System.debug('Execution done');
            Database.update(bankMap.Values());   
        }
    }
    
    public static void leadConversionOnLeadInsertion2(List<Lead> newLead){
        List<Database.LeadConvert> convertList = new List<Database.LeadConvert>();
        for(Lead l : newLead){
            if(l.LeadSource == 'Phone Inquiry' && !l.isConverted){
                Database.LeadConvert lc = new Database.LeadConvert();
                lc.setLeadId(l.Id);
                lc.setConvertedStatus('Closed - Converted');
                lc.ownerid = l.OwnerId;
                convertList.add(lc);
            }
        }
        Database.convertLead(convertList);
   }
    
}