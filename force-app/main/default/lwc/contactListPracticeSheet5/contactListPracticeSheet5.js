import { LightningElement,wire,api } from 'lwc';
import fetchingAccountRecords from '@salesforce/apex/AccountController.getContactList';
import { refreshApex } from '@salesforce/apex';
export default class ContactListPracticeSheet5 extends LightningElement {
    @api accid;
    data=[];
    wiredAccountsResult;
    conColoumns = [{ label: 'Name', fieldName: 'Name' },
        { label: 'Phone', fieldName: 'Phone', type: 'Phone' }];
    @wire (fetchingAccountRecords,{id : '$accid'}) conList(result){
        this.wiredAccountsResult = result;
        if(result.data){
            this.data = result.data;
        }else{
            console.log(result.error);
        }
    } ;

    @api handleParentCall(){
        console.log("Account ID on Contact--->"+ this.accid);
        console.log('1 -- handleParentCall')
        // let newId = this.idd;
        // console.log('2 -- handleParentCall')

        // newId = newId.substring(0,18);
        // console.log('3 -- handleParentCall')

        // this.idd = newId;
        // console.log('4 -- handleParentCall')

        //this.id = this.id.substring(0,17);
        console.log(this.accid);
        console.log('Refreshing');
        refreshApex(this.wiredAccountsResult);
        console.log('Refreshed');
        console.log(this.accid);
        // fetchingAccountRecords({ id: this.id })
		// .then(result => {
		// 	this.data = result;
		// 	//this.error = undefined;
		// })
		// .catch(error => {
		// 	console.log(error);
		// })
    }

}