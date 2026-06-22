public class ScriptForUserLogin {
	static String ADMIN_EMAIL = 'anmolbabel@cyntexa.com';
    static Integer MONTHS_TO_CHECK = 4;
    static Integer LOGIN_THRESHOLD = 10;
    
    public static void test(){
        Date currentDate = System.Today();
		Date dateToCheck = currentDate.addMonths(-1 * MONTHS_TO_CHECK);
        List<String> csvRowValues = new List<String>();
        
        List<AggregateResult> agList = [SELECT UserId,Count(Id) cnt From LoginHistory  WHERE DAY_ONLY(LoginTime) > :dateToCheck Group By UserId HAVING Count(Id) < :LOGIN_THRESHOLD  ];
    
    	for(AggregateResult  ag : agList){
        	System.debug(ag.get('UserId'));
            String userId = String.ValueOf(ag.get('UserId'));
            String count = String.ValueOf(ag.get('cnt'));
            String row = userId + ',' + count;
            
            csvRowValues.add(row);
            
    	}
        String csvColumnHeader = 'UserId, Login Count\n';
        String csvFile = csvColumnHeader + String.join(csvRowValues,'\n');
        
        String documentName = 'UserList';
        Document doc = new Document(Name = documentName, Body = Blob.valueOf(csvFile), Type = 'csv', ContentType='application/vnd.ms-excel');
        
        Messaging.SingleEmailMessage sem = new Messaging.SingleEmailMessage();
        List<String> emailAddress = new List<String>{ADMIN_EMAIL};
        sem.toaddresses = emailAddress;
        sem.setSubject('Leads Conversion');
        sem.plaintextbody = 'HEllo';
        String attachBody = 'Okk';
        List<Messaging.Emailfileattachment> fileList = new List<Messaging.Emailfileattachment>();
        Messaging.Emailfileattachment efa = new Messaging.Emailfileattachment();
		efa.setFileName('User.csv');
		efa.setBody(doc.body); 
        fileList.add(efa);
        sem.setFileAttachments(fileList);
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{sem});
    }
    
    
    public static void changeProfile(){
        Set<Id> userId = new Set<Id>{};
        List<String> profileName = new List<String>{'Customer Community User'};
		List<String> newProfileName = new List<String>{'Customer Community Login User'};
		Map<Id,Profile> profileMap = new Map<Id,Profile> ([SELECT Id,Name FROM Profile Where Name IN : profileName OR NAME IN : newProfileName]); 
        
        Map<Id,Profile> mapforOldProfileId = new Map<Id,Profile>();
        Map<String,Id> newMapForProfileWithOldName = new Map<String,Id>();
        
        for(Id id1 : profileMap.keySet()	){
            Profile p = profileMap.get(id1);
            if(profileName.contains(p.Name)){
                mapforOldProfileId.put(p.Id,p);
            }else{
                newMapForProfileWithOldName.put(p.Name,p.Id);
            }
        }
        
        
        
		List<User> users = [SELECT Name,ProfileId FROM USER WHERE ProfileId IN : profileMap.keySet() ]; 
        for(User u : users){
            Id id1 = u.ProfileId;
            String name = profileMap.get(u.ProfileId).Name;
            u.ProfileId = newMapForProfileWithOldName.get('Customer Community Login User');
            
        }
        System.debug(users);
        update users;
    }
    
    
}