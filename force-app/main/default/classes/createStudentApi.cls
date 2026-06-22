@RestResource(urlMapping = '/createStudent')
global class createStudentApi {
	@HttpPost
    global static String myMethod(){
        // Handle Request
        RestRequest req = RestContext.request;
        
        String str = req.requestBody.toString();
        System.debug(str);
        Map<String ,Object> m1 = (Map<String,Object>) json.deserializeUntyped(str);
        
        System.debug(m1.get('Name'));
        
        
        // Process
        
        Student__c st = new Student__c();
        st.First_Name__c = String.ValueOf(m1.get('Name'));
        st.Student_Phone__c = String.ValueOf(m1.get('Phone'));
        st.Student_Email__c = String.ValueOf(m1.get('Email'));
        st.Course_Opted__c = String.ValueOf(m1.get('Course'));
        
        Database.insert(st);
        
        //Response
        return st.Id;
    }
}