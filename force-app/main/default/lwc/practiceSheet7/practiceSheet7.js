import { LightningElement,track } from 'lwc';
import fetchingOpportunityRecords from '@salesforce/apex/AccountController.getOpportunityList';
export default class PracticeSheet7 extends LightningElement {
    @track data =[];
    displayData = [];
    toSearch;
    coloumns = [{ label: 'Name', fieldName: 'Name' },
                { label: 'Account Name', fieldName: 'AccountName', type: 'text' },
                { label: 'Stage', fieldName: 'StageName', type:'text'}]; 

    connectedCallback(){
        fetchingOpportunityRecords({oppName : ''}).then((result)=>{
            this.data = result;
        }).catch((error)=>{
            console.log(error);
        });
        this.displayData=this.data;
    }

    getRecords(event){
        console.log("Inside Get Records --> "+event.detail.value)
        this.toSearch = event.detail.value;
        // fetchingOpportunityRecords({oppName : event.detail.value}).then((result)=>{
        //     this.data = result;
        //     console.log(JSON.stringify(this.data));
        // }).catch((error)=>{
        //     console.log(error);
        // });
        // this.displayData=this.data;
    }

    handle(){
        fetchingOpportunityRecords({oppName : this.toSearch}).then((result)=>{
            this.data = result;
            console.log(JSON.stringify(this.data));
        }).catch((error)=>{
            console.log(error);
        });
    }
}