@RestResource (urlMapping='/CreateAccOpp')
global with sharing class CreateAccOppAPI {
    
    @HttpPost
    global static Map<String,String> accOpp(){

        RestRequest req = RestContext.request;
        String str = req.requestBody.toString();
        List<Object> l = (List<Object>)json.deserializeUntyped(str);
        Map<String,Account> accMap = new Map<String,Account>();
        Map<String,List<Opportunity>> oppMapWithAccName = new Map<String,List<Opportunity>>();
        for(Object a : l){
            Map<String,Object> m1 = (Map<String,Object>)a;

            Account acc = new Account();
            acc.Name = String.ValueOf(m1.get('AccountName'));
            accMap.put(acc.Name,acc);
            List<Object> oppList = (List<Object>)m1.get('Opportunities');
            List<Opportunity> oppListToAddToMap = new List<Opportunity>();
            for(Object opp : oppList){
                Map<String,Object> oppMap = (Map<String,Object>)opp;
                Opportunity temp = new Opportunity();
                temp.name = String.ValueOf(oppMap.get('Name'));
                temp.StageName = String.ValueOf(oppMap.get('Stage'));
                String date1 =String.ValueOf(oppMap.get('closedDate'));
                if(date1!=null){
                 	temp.CloseDate = Date.parse(date1);
                }
                oppListToAddToMap.add(temp);
            }
            oppMapWithAccName.put(acc.Name,oppListToAddToMap);
        }
        Map<String,String> response = new Map<String,String>();
        Database.SaveResult [] result = Database.insert(accMap.Values(),false);
        Set<Id> successAccId = new Set<Id>();
        for(Database.SaveResult s : result){
            if(s.isSuccess()){
                successAccId.add(s.getId());
            }
        }

        List<Account> accList = [SELECT Name FROM Account WHERE Id IN : successAccId];
        Map<String,Account> successAccMap = new Map<String,Account>();
        for(Account a: accList){
            successAccMap.put(a.Name,a);
        }
        for(String name : accMap.keySet()){
            if(successAccMap.containsKey(name)){
                response.put(name,'Account successfully created');
            }else{
                response.put(name,'Account creation failed with related opportunity');
            }
        }

        //Opp

        //Map<String,Opportunity> oppMap = new Map<String,Opportunity>();
        List<Opportunity> toInsertOppList = new List<Opportunity>();

        for(String name : oppMapWithAccName.keySet()){
            if(successAccMap.containsKey(name)){
                for(Opportunity a : oppMapWithAccName.get(name)){
                    a.AccountId = successAccMap.get(name).Id;
                    toInsertOppList.add(a);
                }
            }
        }

        Database.SaveResult[] s2 = Database.insert(toInsertOppList,false);
        successAccId.clear();
        for(Database.SaveResult s : s2){
            if(s.isSuccess()){
                successAccId.add(s.getId());
            }
        }

        List<Opportunity> oppList = [SELECT Name FROM Opportunity WHERE Id IN : successAccId];
        Map<String,Opportunity> successOppMap = new Map<String,Opportunity>();
        for(Opportunity a : oppList){
            successOppMap.put(a.Name,a);
        }

        for(Opportunity a : toInsertOppList){
            if(successOppMap.containsKey(a.Name)){
                response.put(a.Name, 'Opportunity inserted successfully');
            }else{
                response.put(a.Name,'Opportunity insertion failed');
            }
        }


        return response;
    }
}