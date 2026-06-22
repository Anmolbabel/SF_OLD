public with sharing class AssigningCase_Q3 implements Database.Batchable<SObject> , Database.Stateful {
    Map<Id,Boolean> m1 = new Map<Id,Boolean>();
    Database.SaveResult[] s = new List<Database.SaveResult>();
    public  Database.QueryLocator start(Database.BatchableContext bc){
        List<Case> l = [SELECT OwnerId From Case Where isClosed=true ];
        for(Case a : l){
            if(!m1.containsKey(a.OwnerId)){
                m1.put(a.OwnerId,true);
            }
        }
        return Database.getQueryLocator('SELECT IsClosed , OwnerId From Case WHERE IsClosed = false');
    }

    public  void execute(Database.BatchableContext bc, List<Case> caseList){
        List<Case> toUpdate = new List<Case>();
        System.debug(caseList);
        for(Case a : caseList){
            if(!m1.containsKey(a.OwnerId)){
                m1.put(a.OwnerId,a.IsClosed);
            }else{
                if(m1.get(a.ownerId)){
                    m1.put(a.OwnerId,a.IsClosed);
                }
            }
        }
        
        Integer count=0;
        for(Id key : m1.keySet()){
            if(m1.get(key)){
                if(caseList.size()>count){
                    
                    caseList.get(count).OwnerId = key;
                    toUpdate.add(caseList.get(count));
                    count++;
                }
                
            }
        }
        System.debug(m1);
        if(Schema.SObjectType.Case.isUpdateable()){
            System.debug('Running Update');
            s.addAll(Database.update(toUpdate));
        }
    }

    public  void finish(Database.BatchableContext bc){
        for(Database.SaveResult s1 : s){
            if(s1.isSuccess()){
                System.debug('Success');
            }else{
                System.debug(s1.getId() + '--' + s1.getErrors());
            }
        }
    }
}