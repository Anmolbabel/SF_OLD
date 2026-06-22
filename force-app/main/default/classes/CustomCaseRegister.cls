@RestResource(urlMapping = '/createCase')
global class CustomCaseRegister {
	
	@HttpPost
    global static String myMethod(){
        // Handle Request
        RestRequest req = RestContext.request;
        
        String str = req.requestBody.toString();
        System.debug(str);
        Map<String ,Object> m1 = (Map<String,Object>) json.deserializeUntyped(str);
        
        System.debug(m1.get('PreviousCase'));
        
		Custom_Case__c newCase = new Custom_Case__c();
        newCase.Subject__c = String.ValueOf(m1.get('Subject'));
        newCase.User_Name__c = String.ValueOf(m1.get('UserName'));
		newCase.User_Email__c = String.ValueOf(m1.get('UserEmail'));
        newCase.Description__c = String.ValueOf(m1.get('Description'));
        List<String> objAsStrings = (List<String>) JSON.deserialize(JSON.serialize(m1.get('TroubleshootingStepsTaken')), List<String>.class);
        //String tr = String.join(m1.get('TroubleshootingStepsTaken'),';');
        String tr = String.join(objAsStrings,';');
        newCase.Troubleshooting_steps__c = tr;
        newCase.Sync_Issue__c = String.ValueOf(m1.get('SyncIssue'));
        
        
        System.debug('objAsString----> ' + objAsStrings);
        //String a = String.join(objAsStrings,';');
        System.debug('The String---> ' + tr);
        
        if(!String.isEmpty(String.ValueOf(m1.get('PreviousCase')))){
            String nameField = String.ValueOf(m1.get('PreviousCase'));
            Custom_Case__c parentCase = [SELECT Id FROM Custom_Case__c WHERE NAME = :nameField LIMIT 1];
            newCase.PreviousCase__c = parentCase.Id;
        }
        
        if(!String.isEmpty(String.ValueOf(m1.get('TrackerModel'	)))){
            String nameField = String.ValueOf(m1.get('TrackerModel'));
            Tracker_Model__c parentCase = [SELECT Id FROM Tracker_Model__c WHERE NAME = :nameField LIMIT 1];
            newCase.Tracker_Model__c = parentCase.Id;
        }
		System.debug('Case ----> ' + newCase);
        List<Custom_Case__c> caseList = new List<Custom_Case__c>();
        caseList.add(newCase);
        Database.SaveResult[] saveResult = Database.insert(caseList,false);
        
        for(Database.SaveResult sr : saveResult){
            if(sr.isSuccess()){
                Messaging.SingleEmailMessage sem = new Messaging.SingleEmailMessage();
                Contact a =[SELECT Id From Contact WHERE Name = 'Contact2' LIMIT 1];
                System.debug('Contact --->  ' + a);
                List<String> emailAddress = new List<String>{String.ValueOf(m1.get('UserEmail'))};
                sem.toaddresses = emailAddress;
                sem.setTargetObjectId(a.Id);
                sem.setWhatId(newCase.Id);
                //sem.setSubject('Your Case Registration Confirmation');
                //sem.plaintextbody = 'Dear' +String.ValueOf(m1.get('UserName')) +  ',\n';
				EmailTemplate emailTemplate = [Select Id,Subject,Description,DeveloperName,Body from EmailTemplate where name = 'Custom Case Template' LIMIT 1];
                sem.setTemplateID(emailTemplate.Id); 
                Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{sem});
                
            }
        }
        
        // Process
        /*
        Student__c st = new Student__c();
        st.First_Name__c = String.ValueOf(m1.get('Name'));
        st.Student_Phone__c = String.ValueOf(m1.get('Phone'));
        st.Student_Email__c = String.ValueOf(m1.get('Email'));
        st.Course_Opted__c = String.ValueOf(m1.get('Course'));
        
        Database.insert(st);
		*/
        
        //Response
        return 'Okk';
    }
}