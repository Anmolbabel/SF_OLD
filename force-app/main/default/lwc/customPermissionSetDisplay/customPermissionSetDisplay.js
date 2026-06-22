import { LightningElement,wire } from 'lwc';
import getRecords from '@salesforce/apex/PermissionSetController.getPermSet';
export default class CustomPermissionSetDisplay extends LightningElement {
    data=[];
    columns = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Object Name', fieldName: 'ObjectName'},
    { label: 'Read', fieldName: 'PermissionsRead',type: 'boolean', },
    { label: 'Create', fieldName: 'PermissionsCreate',type: 'boolean' },
    { label: 'Edit', fieldName: 'PermissionsEdit',type: 'boolean' },
    { label: 'Delete', fieldName: 'PermissionsDelete',type: 'boolean' },
    { label: 'Read All Records', fieldName: 'PermissionsViewAllRecords',type: 'boolean' },
    { label: 'Modify All Records', fieldName: 'PermissionsModifyAllRecords',type: 'boolean' },
];
    @wire (getRecords) wiredResult({error,data}){
        if(data){
            this.data = JSON.parse(JSON.stringify(data))
            this.data.forEach(element => {
                if(element.ObjectPerms != null){
                element['ObjectName'] = (element.ObjectPerms[0].SobjectType);
               element.PermissionsRead = "" +  element.ObjectPerms[0].PermissionsRead;
               element.PermissionsCreate = element.ObjectPerms[0].PermissionsCreate;
               element.PermissionsEdit = element.ObjectPerms[0].PermissionsEdit;
               element.PermissionsDelete = element.ObjectPerms[0].PermissionsDelete;
               element.PermissionsViewAllRecords = element.ObjectPerms[0].PermissionsViewAllRecords;
               element.PermissionsModifyAllRecords = element.ObjectPerms[0].PermissionsModifyAllRecords;
                }
               
            });
            console.log("Data ---> " + JSON.stringify(this.data));
        }else{ 
            console.log("Error ----> " + error);
        }
    }


}