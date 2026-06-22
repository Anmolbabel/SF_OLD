public class ForDML {
/*
    public static void test(){
        /*
        String s = 'SELECT SUM(Amount) from Opportunity';
        AggregateResult ar1  = Database.query(s);
        System.debug(ar1);
        
        Integer i = [SELECT Count() from Opportunity];
        System.debug(i);
        
    }
    
    public static void appendingName(){
        List<Student__c> l = [SELECT Student_Name__c FROM Student__c WHERE Student_Name__c LIKE 'S%'];
        for(Integer i =0;i<l.size();i++){
            l.get(i).Student_Name__c = l.get(i).Student_Name__c + ' Test ' + (i+1);
        }
        update l;
    }
    
    public static void createOpportunitiesWithoutLinks(){
        Opportunity o =new Opportunity(Name = 'Opp 1' , StageName = 'Prospecting',CloseDate = Date.newInstance(2025, 12, 1));
        List<Account> l = [SELECT Id,Name,(SELECT Name FROM Opportunities) From Account];
        List<Opportunity> o1 = new List<Opportunity>();
        for(Integer i =0;i<l.size();i++){
            if(l.get(i).Opportunities.isEmpty()){
                o.AccountId = l.get(i).Id;
                o1.add(o.clone(false,true,false,false));
              
            }
        }
       
        Database.SaveResult[] s= Database.insert(o1);
            for(Database.SaveResult s1 : s){
                if(s1.isSuccess()){
                    System.debug('Successfull ' +  s1.getId());
                }else{
                    System.debug('Failed' + s1.getId() );
                }
            }
        /*
        for(Integer i =0;i<l.size();i++){
            if(l.get(i).Opportunities.isEmpty()){
                o1.get(count).Account =l.get(i);
                count++;
            }
        }
        Database.update(o1);
        
    }
    
    
    public static void testForOpp(){
        Contact c = new Contact(lastName = 'Yoo');
        Database.SaveResult s= Database.insert(c);
                if(s.isSuccess()){
                    System.debug('Successfull ' +  s.getId());
                }else{
                    System.debug('Failed' + s.getId() );
                }
    }
    
    public static void manipulateAccountAndContact(){
        Account a = new Account(Name = 'Unive Container');
        Database.SaveResult s=Database.insert(a);
        if(s.isSuccess()){
                  System.debug('Account Successfull ' +  s.getId());
        }else{
                  System.debug('Account Failed' + s.getId() );
                }
        Contact c = new Contact(lastName = 'Carter last', AccountId=a.Id);
        s=Database.insert(c);
        if(s.isSuccess()){
                  System.debug('Contact Successfull ' +  s.getId());
        }else{
                  System.debug('Contact Failed' + s.getId() );
                }
        Database.DeleteResult dr=Database.delete(a);
        if(dr.isSuccess()){
                  System.debug('Account Del Successfull ' +  dr.getId());
        }else{
                  System.debug('Account Del Failed' + dr.getId() );
                }
        
        Database.UndeleteResult ur=Database.undelete(a);
        
        if(ur.isSuccess()){
                  System.debug('Account undel Successfull ' +  ur.getId());
        }else{
                  System.debug('Account undel Failed' + ur.getId() );
                }

    }
    
    public static void deleteRecord(){
        List<Account> a = [SELECT Name from Account WHERE Name Like 'Unive %'];
        Database.DeleteResult[] dr = Database.delete(a);
        for(Database.DeleteResult d: dr){
            if(d.isSuccess()){
                  System.debug('Account Del Successfull ' +  d.getId());
            }else{
                  System.debug('Account Del Failed' + d.getId() );
                }
        }
     }
    
    
     public static void deleteStudentsWithSecondLetterR(Date dateValue1, Date dateValue2){
        //List<Student__c> l = [SELECT Name,Student_Name__c,LastModifiedDate from Student__c WHERE Student_Name__c LIKE '_R%'AND isDeleted=true ALL ROWS ];
        List<Student__c> l = [SELECT Name,Student_Name__c,LastModifiedDate from Student__c WHERE LastModifiedDate>:dateValue1 AND LastModifiedDate<:dateValue2 AND Owner.Name = 'Anmol Babel' AND isDeleted=true ALL ROWS ];
    
         for(Student__c s:l){
             System.debug(s.Student_Name__c + '--->' + s.LastModifiedDate);
         }
         
    }
    
    public static void insertAccountContactRecords(){
        Account a = new Account(Name = 'Test Account' ,Company_Email__c = 'testCompany@gmail.com');
        Account reference = new Account(Company_Email__c = 'testCompany@gmail.com');
        Contact c= new Contact(LastName='Doe',Account =reference);
        Database.SaveResult[] s=Database.insert(new List<SObject>{a,c});
        for(Database.SaveResult s1:s){
            if(s1.isSuccess()){
                System.debug('Success ' + s1.getId() );
            }else{
                System.debug('Fail ' + s1.getId());
            }
        }        
    }
    
    public static void opportunityLine(){
        Opportunity o1 = [SELECT id from Opportunity where Id = '006fj0000097Nh6AAE'];
        PriceBook2 p2 = [SELECT id,(SELECT UnitPrice From PricebookEntries Where Product2.Name = 'GenWatt Diesel 10kW') from PriceBook2 where Name = 'Standard Price Book'];
        o1.PriceBook2Id = p2.Id;
        Database.update(o1);
        Product2 p = [SELECT id,Name from Product2 WHERE Name = 'GenWatt Diesel 10kW'];
        OpportunityLineItem o = new OpportunityLineItem(OpportunityId = o1.Id,Product2Id= p.Id,Quantity = 10,UnitPrice=p2.PricebookEntries.get(0).UnitPrice);
        Database.SaveResult s = Database.insert(o);
        if(s.isSuccess()){
            System.debug('Success ' + s.getId());
        }else{
            System.debug('Fail ' +  s.getId());
        }
    }
    
    public static void oppLineProduct(){
        PriceBook2 p2 = [SELECT id,(SELECT UnitPrice From PricebookEntries Where Product2.Name = 'GenWatt Diesel 10kW') from PriceBook2 where Name = 'Standard Price Book'];
        Product2 p = [SELECT id,Name from Product2 WHERE Name = 'GenWatt Diesel 10kW'];
        List<SObject> pushList = new List<SObject>();
        List<Opportunity> oppParent = new List<Opportunity>();
        for(Integer i=1;i<=5;i++){
            Account parent = new Account(Name = 'New Account ' + i,Company_Email__c = 'newAccount'+ i+'@gmail.com');
            Account reference = new Account (Company_Email__c = 'newAccount'+ i+'@gmail.com');
            Contact c = new Contact(LastName = 'New Contact ' +i,Account = reference);
            Opportunity o= new Opportunity(Name = 'New Opportunity ' + i,StageName = 'Prospecting',CloseDate = Date.newInstance(2026, 2, 1),Account = reference,Pricebook2Id= p2.Id);
            pushList.add(parent);
            pushList.add(c);
            pushList.add(o);  
            oppParent.add(o);
        }
        pushList.sort();

        Database.SaveResult[] s =Database.insert(pushList);
        for(Database.SaveResult s1 : s){
            if(s1.isSuccess()){
                System.debug('Success ' + s1.getId());
            }else{
                System.debug('Fail ' + s1.getId());
            }
        }
        List<OpportunityLineItem> oppLineItem = new List<OpportunityLineItem>();
        for(Integer i =0;i<oppParent.size();i++){
            OpportunityLineItem o = new OpportunityLineItem(Product2Id = p.Id,UnitPrice=p2.PricebookEntries.get(0).UnitPrice,OpportunityId=oppParent.get(0).Id,Quantity=10);
            oppLineItem.add(o);
        }

        s=Database.insert(oppLineItem);
        System.debug('----------------------');
        for(Database.SaveResult s1 : s){
            if(s1.isSuccess()){
                System.debug('Success ' + s1.getId());
            }else{
                System.debug('Fail ' + s1.getId());
            }
        }
    }
    
    public static void oppLineItem2(){
        PriceBook2 p2 = [SELECT id,(SELECT UnitPrice From PricebookEntries Where Product2.Name = 'GenWatt Diesel 10kW') from PriceBook2 where Name = 'Standard Price Book'];
        Product2 p = [SELECT id,Name from Product2 WHERE Name = 'GenWatt Diesel 10kW'];
        List<SObject> pushList = new List<SObject>();
        
        for(Integer i=1;i<=5;i++){
            Account parent = new Account(Name = 'New Account ' + i,Company_Email__c = 'newAccount'+ i+'@gmail.com');
            Account reference = new Account (Company_Email__c = 'newAccount'+ i+'@gmail.com');
            Contact c = new Contact(LastName = 'New Contact ' +i,Account = reference);
            Opportunity o= new Opportunity(Name = 'New Opportunity ' + i,StageName = 'Prospecting',CloseDate = Date.newInstance(2026, 2, 1),Account = reference,Pricebook2Id= p2.Id);
            pushList.add(parent);
            pushList.add(c);
            pushList.add(o);  
         
        }
        pushList.sort();
        
        Database.SaveResult[] s =Database.insert(pushList);
        List<Opportunity> oppParent = [SELECT Name from Opportunity where Name Like 'New Opportunity%'];
        List<OpportunityLineItem> oppLineItem = new List<OpportunityLineItem>();
        for(Integer i =0;i<oppParent.size();i++){
            OpportunityLineItem o = new OpportunityLineItem(Product2Id = p.Id,UnitPrice=p2.PricebookEntries.get(0).UnitPrice,OpportunityId=oppParent.get(i).Id,Quantity=10);
            oppLineItem.add(o);
        }

        s=Database.insert(oppLineItem);
    }
    
    public static void DelRecord(){
        List<Account> acc = [SELECT Name from Account Where Name Like 'New Account%'];
        delete acc;
    }
    
    public static void checkForOppLineItem(){
        
        PriceBook2 p2 = [SELECT id,(SELECT UnitPrice From PricebookEntries Where Product2.Name = 'GenWatt Diesel 10kW') from PriceBook2 where Name = 'Standard Price Book'];
        Product2 p = [SELECT id,Name from Product2 WHERE Name = 'GenWatt Diesel 10kW'];
        List<Opportunity> oppParent = [SELECT Name from Opportunity where Name Like 'New Opportunity%'];
        List<OpportunityLineItem> oppLineItem = new List<OpportunityLineItem>();
        for(Integer i =0;i<oppParent.size();i++){
            OpportunityLineItem o = new OpportunityLineItem(Product2Id = p.Id,UnitPrice=p2.PricebookEntries.get(0).UnitPrice,OpportunityId=oppParent.get(i).Id,Quantity=10);
            oppLineItem.add(o);
        }

        

    }
    
    public static void deleteOpp(){
        List<AggregateResult> l = [SELECT AccountId,Count(Id) From Opportunity Where IsClosed=false Group By AccountId HAVING Count(Id)>2];
        List<AggregateResult> l2 = [SELECT AccountId,Count(Id) From Opportunity Where IsClosed=true Group By AccountId ];
        List<Id> delAccountList = new List<Id>();
        Boolean check=true;
        for(AggregateResult o: l){
            for(AggregateResult e:l2){
                //System.debug('-->' + e.get( 'AccountId'));
                
                if(o.get('AccountId') == e.get('AccountId')){
                   // System.debug('-->>>' + e.get( 'AccountId'));
                    check=false;
                    
                }
            }
            if(check){
                delAccountList.add((Id)o.get('AccountId'));
                
            }else{
                check=true;
            }
            
        }
        
        System.debug(delAccountList);
        Database.delete(delAccountList);


    }
    
    public static void totalRecordsInObject(String objectName){
        String s = 'SELECT Count(Id) cnt  from ' + objectName;
        List<AggregateResult> l = Database.query(s);
        Integer i =(Integer)l.get(0).get('cnt');
        System.debug(i);
    }
    */
    
    //public static void 
    //
    public static void test(){
        
        DateTime dt = DateTime.now();
        DateTime dt1 = dt-1;
        Date d = dt1.date();
        Time t = dt1.time();
        
       
        dt1=dt1.addMinutes(29);
        dt1=dt1.addSeconds(35);
        //DateTime newdt1 = DateTime.newInstance(d,t);
        System.debug(dt);
        System.debug(dt1);
        //System.debug(newdt1);
        
        /*
        String query = 'SELECT Name FROM Lead WHERE LeadSource= \'Phone Inquiry\' AND isConverted = false';
        List<Lead> l = Database.query(query);
        System.debug(l);
		*/
        Case l = [SELECT OwnerId From Case Where  CaseNumber = '00001038'];
        Case another = [SELECT OwnerId From Case Where  CaseNumber = '00001029'];
        l.OwnerId = another.OwnerId;
        Database.update(l);
        System.debug(l);
        //for(Case a: openCase){
       //     a.Status = 'Closed';
       // }
       // Database.SaveResult[] s = Database.update(openCase);
        
        
        //for(Database.SaveResult )
    }
}