public class Test {
    public static Map<Id, List<Opportunity>> opportunitiesRelatedToAccountMap  = new Map<Id, List<Opportunity>>(); 
    public static Map<Id, List<Contact>> contactsRelatedToAccountMap = new Map<Id, List<Contact>>();
    public static Map<Id, List<Note>> notesRelatedToAccountMap = new Map<Id, List<Note>>();
	public static void getContactMapByEmail() {
        /*
        List<Contact> l1 = [SELECT FirstName, LastName, Email From Contact];
        Map<String , List<Contact>> m1 = new Map<String , List<Contact>>();
		for(Contact c : l1){
            String a= c.FirstName.substring(0, 1);
            List<Contact> temp = new List<Contact>{c};
            for(Integer i=0;i<l1.size();i++){
                if(l1.get(i).FirstName.substring(0,1) == a){
                    temp.add(l1.get(i));
                }
        }
             m1.put(a,temp);
        }
        
        System.debug(m1);
        /*
        Map<String , Integer> m1 = new Map<String , Integer>();
        m1.put('a',1);
        m1.put('a',2);
        System.debug(m1);
		
        
        List<Opportunity> l1 = [SELECT StageName,Amount From Opportunity];
        Map<String , Decimal> m1= new Map<String , Decimal>();
        for(Opportunity o : l1){
            Decimal d = o.Amount;
            if(m1.containsKey(o.StageName)){
                d +=m1.get(o.StageName);
            }
            m1.put(o.StageName,d);
        }
        System.debug(m1);
		
        List<Opportunity> l1 = [SELECT Name, StageName, LeadSource From Opportunity];
        Map<String, List<Opportunity>> m1 = new Map<String, List<Opportunity>>();
        for(Opportunity o : l1){
            String a= o.LeadSource + '-' + o.StageName;
            List<Opportunity> temp = new List<Opportunity>();
            for(Integer i=0;i<l1.size();i++){
                String check = l1.get(i).LeadSource + '-' + l1.get(i).StageName;
                if(check == a){
                    temp.add(l1.get(i));
                }
        }
             m1.put(a,temp);
        }
       // List<String> test = new List<String>();
        //test.addAll(m1.keySet());
            for(String key : m1.keySet() ){
            System.debug( key + '-->' +  m1.get(key));
        }
		
        List<Lead> l1 = [SELECT FirstName, LastName, Email, Status From Lead];
        Map<String, List<Lead>> m1 = new Map<String, List<Lead>>();
        for(Lead l : l1){
            String a= l.Status;
            List<Lead> temp = new List<Lead>();
            for(Integer i=0;i<l1.size();i++){
                String check = l1.get(i).Status;
                if(check == a){
                    temp.add(l1.get(i));
                }
        }
             m1.put(a,temp);
        }
        System.debug(m1);
    
    }

		
        List<Contact> l1 = [SELECT FirstName,LastName,Email From Contact];
        Map<String , Contact> m1 = new Map<String,Contact>();
        for(Contact c : l1){
            m1.put(c.Email,c);
        }
		System.debug(m1);
		/*
        Map<String, List<Bank_Account__c>> m1 = new Map<String, List<Bank_Account__c>>();
        List<Bank_Account__c> l1 = [SELECT RecordType.Name From Bank_Account__c ];
        for(Bank_Account__c ba : l1){
            String a = ba.RecordType.Name;
            if(!m1.containsKey(a)){
                m1.put(a,new List<Bank_Account__c>());
            }
            List<Bank_Account__c> temp = m1.get(a);
            temp.add(ba);
            m1.put(a,temp);
            
           
        }
*//*
		
         Map<String, List<Case>> m1 = new Map<String, List<Case>>();
        List<Case> l1 = [SELECT ID,Priority From Case];
        for(case c : l1){
            String a = c.Priority;
            if(!m1.containsKey(a)){
                m1.put(a,new List<Case>());
            }
            List<Case> temp = m1.get(a);
            temp.add(c);
            m1.put(a,temp);
            
           
        }
        
    
       System.debug(m1);
	*/
        /*
      	 Map<Id, List<Faculty__c>> m1 = new Map<Id, List<Faculty__c>>();
        List<Faculty__c> l1 = [SELECT OwnerId,ID From Faculty__c WITH SECURITY_ENFORCED];
        for(Faculty__c f : l1){
            Id a = f.OwnerId;
            if(!m1.containsKey(a)){
                m1.put(a,new List<Faculty__c>());
            }
            List<Faculty__c> temp = m1.get(a);
            temp.add(f);
            m1.put(a,temp);   
        }
        System.debug(m1);
		
        List<String> l3 =new List<String>{'a','b'};
        List<List<String>> inputList =new List<List<String>>{new List<String>{'a','b','a','v','c'},new List<String>{'x','x','y','c','q'}};
        for(List<String> l1 : inputList){
           
            for(Integer i=l1.size()-1;i>=0;i--){
                String a = l1.remove(i);
                if(!l1.contains(a)){
                    l1.add(i,a);
                    
                }
            }
            l1.sort();
        }
        System.debug(inputList);
		*/
        List<Account> l = [SELECT Name , (SELECT Id from Opportunities), (SELECT firstName from Contacts), (SELECT CreatedBy.Name from Notes ) from Account];
        for(Account a : l){
            opportunitiesRelatedToAccountMap.put(a.Id,a.Opportunities);
            contactsRelatedToAccountMap.put(a.Id,a.Contacts);
            notesRelatedToAccountMap.put(a.Id, a.Notes);
        }
        for(String key : opportunitiesRelatedToAccountMap.keySet()){
            System.debug(key + ' --> '+opportunitiesRelatedToAccountMap.get(key));
        }
    }
	public static List<AggregateResult> storedListOfStudentWithAvgRating(){
        List<AggregateResult> l = [SELECT AVG(Rating_out_of_10__c), Rating_of_Student__r.Id From Rating__c Group By Rating_of_Student__r.Id ORDER BY AVG(Rating_out_of_10__c) ASC];
        return l;
    }
    
    public static void newTest(){
        //Decimal age = System.today() - Date.newInstance(2024,12,1);
        //System.debug(age);
        //
		List<Account> a = [SELECT Id, ParentId FROM Account];
        for(Account a1 : a){
            System.debug('Id ---> ' + a1.Id);
            System.debug('Parent Id ---> ' + a1.ParentId);
        }
    }
	

}