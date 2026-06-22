@RestResource(urlMapping='/convertLead')
global with sharing class LeadConvertApi_Q1b {
    @HttpPost
    global static String convertLeadApi(){
        RestRequest req = RestContext.request;
        String str = req.requestBody.toString();
        Map<String,Object> body = (Map<String,Object>)json.deserializeUntyped(str);

        String name = String.valueOf(body.get('LeadName'));
        Boolean opp = Boolean.valueOf(body.get('Create_opp'));

        List<Lead> leads = [SELECT Name,Id,OwnerId FROM Lead WHERE Name = :name];

        List<Database.LeadConvert> lc = new List<Database.LeadConvert>();
        for(Lead a : leads){
            Database.LeadConvert l = new Database.LeadConvert();
            l.setLeadId(a.Id);
            l.ownerid = a.OwnerId;
            l.setConvertedStatus('Closed - Converted');
            l.setDoNotCreateOpportunity(!opp);
            lc.add(l); 
        }

        List<Database.LeadConvertResult> result = Database.convertLead(lc);
        List<Id> leadId = new List<Id>();
        for(Database.LeadConvertResult l : result){
            if(l.isSuccess()){
                leadId.add(l.getLeadId());
            }
        }
		String jsonString = (String) json.serialize(leadId);
        String returnString = 'These leads are converted:' + jsonString;
        
        
        
        return returnString;

    }
}