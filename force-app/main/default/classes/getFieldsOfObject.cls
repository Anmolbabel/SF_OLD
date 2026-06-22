public with sharing class getFieldsOfObject {
    @AuraEnabled(cacheable=true)
    public static List<String> getFields(){
        String obj = 'Contact';
        Map<String,sObjectField> m1 = Schema.getGlobalDescribe().get(obj).getDescribe().fields.getMap();
        //for(sObjectField s:m1.Values()){
          //  System.debug(s + ' ---> ' + s.getDescribe());
        //}
        //
        System.debug(Schema.getGlobalDescribe().get(obj).getDescribe().fields);
        System.debug('Fields List ---> + ' +  m1.keySet());
        List<String> newStr = new List<String>();
        newStr.addAll(m1.keySet());
        return newStr;
        
    }
}