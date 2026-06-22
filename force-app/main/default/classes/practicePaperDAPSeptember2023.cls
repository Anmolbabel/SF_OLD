@RestResource(urlMapping = '/getConTax')
global class practicePaperDAPSeptember2023 {
	@HttpPost
    global static String myMethod(){
        // Handle Request
        RestRequest req = RestContext.request;
        
        String str = req.requestBody.toString();
        System.debug(str);
        List<practicePaperDAPSeptember2023Wrapper> a = (List<practicePaperDAPSeptember2023Wrapper>) json.deserialize(str.replaceAll('__c','_c'),List<practicePaperDAPSeptember2023Wrapper>.class);
        
        System.debug(a);
		
		//List<Contact> toInsert = new List<Contact>();
        Map<String,Contact> toInsert = new Map<String,Contact>();
        //List<String> email = new List<String>();
        for(practicePaperDAPSeptember2023Wrapper j : a){
            Contact c = new Contact();
            c.LastName = j.Name;
            c.Email = j.Email;
            //email.add(j.Email);
            toInsert.put(j.Email,c);
        }
       	//List<Contact> alreadyExistCon = [SELECT Id,Email FROM Contact WHERE Email IN : toInsert.keySet()];
        
        /*
        if(!alreadyExistCon.isEmpty()){
            for(Contact c : alreadyExistCon){
                if(toInsert.containsKey(c.Email)){
					Contact temp = toInsert.get(c.Email);
                   	temp.Id = c.Id;
                }
            }    
        }
	*/
        System.debug(toInsert);
        
        Database.UpsertResult[] contactResult = Database.upsert(toInsert.values(),Contact.Fields.Email,false);
        
        System.debug(toInsert);
        
        List<Tax_Return__c> trList = new List<Tax_Return__c>();
        for(practicePaperDAPSeptember2023Wrapper wrapper : a){
            for(practicePaperDAPSeptember2023Wrapper.Salary temp : wrapper.Salaries){
                Tax_Return__c tr = new Tax_Return__c();
                tr.Amount__c = temp.Amount;
                tr.Month__c = temp.Month;
                tr.External_Id__c = temp.external_id_c;
                tr.Contact__c = toInsert.get(wrapper.Email).Id;
                trList.add(tr);
            }
        }
        
        Database.UpsertResult[] trResult =Database.upsert(trList,Tax_Return__c.Fields.External_Id__c,false);
        System.debug(trList);
        
        //System.debug(m1.get('Name'));
        
        
        // Process
        
        //Student__c st = new Student__c();
        //st.First_Name__c = String.ValueOf(m1.get('Name'));
        //st.Student_Phone__c = String.ValueOf(m1.get('Phone'));
        //st.Student_Email__c = String.ValueOf(m1.get('Email'));
        //st.Course_Opted__c = String.ValueOf(m1.get('Course'));
        
        //Database.insert(st);
        
        //Response
        ResponseWrapper response = new ResponseWrapper();
        for(Database.UpsertResult upr : contactResult){
            if(upr.isSuccess()){
                response.Success_Count++;
            }else{
                
                response.records.add(new ResponseWrapper.RecordsList());
                //response.records[response.Failed_Count].record = String.ValueOf(upr.getErrors()[0].getFields());
                response.records[response.Failed_Count].record = String.ValueOf(upr.getErrors());
                response.records[response.Failed_Count].error = String.ValueOf(upr.getErrors()[0].getMessage());
				response.Failed_Count++;
            }
        }
        
        for(Database.UpsertResult upr : trResult){
            if(upr.isSuccess()){
                response.Success_Count++;
            }else{
                
                response.records.add(new ResponseWrapper.RecordsList());
                //response.records[response.Failed_Count].record = String.ValueOf(upr.getErrors()[0].getFields());
                response.records[response.Failed_Count].record = String.ValueOf(upr.getErrors());
                response.records[response.Failed_Count].error = String.ValueOf(upr.getErrors()[0].getMessage());
				response.Failed_Count++;
            }
        }
        
        
        String responseStr = JSON.serialize(response);
        return responseStr;
    }
    
    
    
    
}