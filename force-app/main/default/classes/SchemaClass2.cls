public class SchemaClass2 {
    public static void test(){
        String obj = 'Opportunity';
        String field = 'ExpectedRevenue';
        //Map<String, Schema.FieldSet> fieldMap = Schema.getGlobalDescribe().get(obj).getDescribe().fields.getMap();
        Map <String , Schema.FieldSet> fieldMap = Schema.SObjectType.Opportunity.fieldSets.getMap();
        for(String s : fieldMap.keySet()){
            System.debug(fieldMap.get(s).getDescription());
        }
        
        System.debug(fieldMap.get('editable'));
        System.debug(Schema.getGlobalDescribe().get(obj).getDescribe().fields.getMap().get(field).getDescribe().isUpdateable());
    }
}