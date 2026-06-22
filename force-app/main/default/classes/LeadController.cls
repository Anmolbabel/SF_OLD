public with sharing class LeadController {
    @AuraEnabled(cacheable=true)
    public static List<Lead> getRecords(){
        return [SELECT Id,Name FROM Lead];
    }

    @AuraEnabled
    public static List<Lead> getRecordsImp(String name){
        String newName = name+ '%';
        return [SELECT Id,Name FROM Lead WHERE Name LIKE :newName];
    }

    @AuraEnabled
    public static List<Lead> getRecordsByTypes(String RecordType){
        return [SELECT Id,Name,AnnualRevenue,Phone,Email,Company FROM Lead WHERE RecordType.Name = :RecordType];
    }
}