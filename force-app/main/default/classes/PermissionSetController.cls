public with sharing class PermissionSetController {
    @AuraEnabled(cacheable=true)
    public static List<PermissionSet> getPermSet(){
        return [SELECT  Name,(SELECT SobjectType, ParentId, PermissionsRead, PermissionsCreate, PermissionsEdit , PermissionsDelete, PermissionsViewAllRecords, PermissionsModifyAllRecords FROM ObjectPerms),PermissionsModifyAllData FROM PermissionSet WHERE IsCustom = true ];
    }
}