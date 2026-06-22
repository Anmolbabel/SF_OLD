public class SchemaClass {
    public static void check(){
        String obj = 'Case';
        Map<String,sObjectField> m1 = Schema.getGlobalDescribe().get(obj).getDescribe().fields.getMap();
        for(sObjectField s:m1.Values()){
            System.debug(s + ' ---> ' + s.getDescribe());
        }
        //List<Account> l = [SELECT m1.Values() FROM Account Limit 1];
    }
    
    public static void getAllFields(){
       // List<Account> l = [SELECT FIELDS(CUSTOM) FROM Account Limit 1];
        //System.debug(l);
    }
    
    public static Map<String,DisplayType> getFieldNames(String objName){
        Map<String,sObjectField> m1 = Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap();
       // System.debug('Field Name ----> Data Type');
        Map<String,DisplayType> returnMap = new Map<String,DisplayType>();
        for(sObjectField s : m1.Values()){
            //System.debug(s.getDescribe().getName() +' ----> ' + s.getDescribe().getType());
            returnMap.put(s.getDescribe().getName() , s.getDescribe().getType());
        }
     
        return returnMap;
    }
    
    public static List<String> getPicklistValues(String objName,String pickName){
        Map<String,sObjectField> m1 = Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap();
        List<PicklistEntry> pE = m1.get(pickName).getDescribe().getPicklistValues();
        //System.debug(m1.get(pickName).getDescribe().getPicklistValues().get(0).getValue());
        List<String> returnList = new List<String>();
        for(PicklistEntry p : pE){
            returnList.add(p.getValue());
        }
       // System.debug(returnList);
       return returnList;
    }
    @future(callout=true)
    public static void getVaules(String pickName){
        String objName='Opportunity';
        Map<String,sObjectField> m1 = Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap();
        List<PicklistEntry> pE = m1.get(pickName).getDescribe().getPicklistValues();
        List<String> pickValues = new List<String>();
        for(PickListEntry p:pE){
            pickValues.add(p.getValue());
        }
        System.debug(pickValues);
        System.debug(pE);
    }
    
    public static void getAllCustomFields(String objName){
        Map<String,sObjectField> m1 = Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap();
        String query = 'SELECT Id ';
        for(String s : m1.keySet()){
            if(s.contains('__c')){
                query +=',' + m1.get(s);
            }
        }
        query+= ' FROM ' + objName;
        System.debug(Database.query(query));
    }
    
    public static Boolean isFieldEditable(String objName,String fieldName){
        Boolean check = false;
        Map<String,sObjectField> m1 = Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap();
        for(String key : m1.keySet()){
            if(key==fieldName){
                check = m1.get(key).getDescribe().isPermissionable();
            }
        }
        //System.debug(check);
        return check;
    }
    
    public static List<String> getChildRecordNames(String objName){
        sObjectType s = Schema.getGlobalDescribe().get(objName);
        //System.debug(s.getDescribe().getChildRelationships().getRelationshipName);
        List<ChildRelationship> l = s.getDescribe().getChildRelationships();
        List<String> childName = new List<String>();
        for(ChildRelationship c : l){
            //System.debug(c.getChildSObject().getDescribe().getName());
            childName.add(c.getChildSObject().getDescribe().getName());
        }
     
        return childName;
        
    }
    
    public static void test(){
        String pick='StageName';
        String pickName='Prospecting';
        
            String query= 'SELECT FIELDS(STANDARD) FROM Opportunity WHERE '+ pick +'='+'\'' +pickName + '\'';
            List<Opportunity> oppList = Database.query(query); 
        System.debug(oppList);
    }
}