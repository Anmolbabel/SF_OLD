import { LightningElement,wire } from 'lwc';
import fetchingAccountRecords from '@salesforce/apex/AccountController.getAccountList';
export default class PracticeSheet5 extends LightningElement {
        data=[];
        id;
        accColoumns = [{ label: 'Name', fieldName: 'Name' },
            { label: 'Industry', fieldName: 'Industry', type: 'text' }];
        @wire (fetchingAccountRecords) accList({error,data}){
            if(data){
                this.data = data;
                console.log(this.data);
            }else{
                console.log('Error');
                console.log(error);
            }
        } ;

    getSelectedId(event){
        console.log('getSelectedId');
        const selectedRows = event.detail.selectedRows;
        console.log(JSON.stringify(selectedRows));
        if(selectedRows.length == 0){
            this.id= undefined;
        }
        for (let i = 0; i < selectedRows.length; i++){
            console.log("You selected: " + selectedRows[i].Id);
            this.id = selectedRows[i].Id;
        }
        console.log('current this.id: ', this.id);
        this.template.querySelector('c-contact-list-practice-sheet5').handleParentCall();
        console.log('end getSelectedId')
    }

}