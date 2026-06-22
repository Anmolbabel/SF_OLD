public class updateCityOnStudent {
    @future(callout=true)
    public static void updateCity(String ip,Id id){
        
        HttpRequest req = new HttpRequest();
        
        req.setEndPoint('https://geo.ipify.org/api/v2/country,city?apiKey=at_KBDiv2fkDeYmdkeFxTaCIz6DXlDDo&ipAddress=' + ip);
        req.setMethod('GET');
        
        Http h = new Http();
        HttpResponse res = new HttpResponse();
        res = h.send(req);
        String str = String.ValueOf(res.getBody());
        Map<String,Object> m1 =(Map<String,Object>)json.deserializeUntyped(str);
        //String str2 = String.ValueOf(m1.get(1).get('city'));
        Map<String,Object> m2 = (Map<String,Object>)m1.get('location');
		//Map<String , Object> m2 =(Map<String,Object>)json.deserializeUntyped(str2);
        Student__c s = new Student__c();
        s.City__c = String.ValueOf(m2.get('city'));
        s.Id = id;
        //System.debug(str2);
        //System.debug(m2.get('city'));
        Database.update(s);
    }
}