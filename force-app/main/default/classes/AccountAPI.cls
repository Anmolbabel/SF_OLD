@RestResource(urlMapping='/getAccCont')
global class AccountAPI {
    public class contacts2{
        public String Name;
    }
    @HttpPost
    global static String getAccountAndContact(){
        RestRequest res = RestContext.request;
        String str = res.requestBody.toString();
        Map<String,Object> m1 = (Map<String,Object>) json.deserializeUntyped(str);

        String name = String.valueOf(m1.get('Name'));

        List<Account> acc = [SELECT Name,(SELECT LastName FROM Contacts),NumberOfEmployees FROM Account WHERE Name = :name];
        Map<String,Object> returnMap = new Map<String,Object>(); 
        for(Account a: acc){
            Map<String,Object> conMap2 = new Map<String,Object>();
            for(Integer i=1;i<=a.contacts.size();i++){
                contacts2 c1 = new contacts2();
                c1.name = a.contacts.get(i-1).LastName;
                conMap2.put('Contact'+i,c1);
            }
            returnMap.put('NumberOfEmployees',a.NumberOfEmployees);
			returnMap.put('Name',a.Name);
            returnMap.put('Contacts',conMap2);

        }
        String jsonString = (String)json.serialize(returnMap);
        return jsonString;
        
        
    }
}