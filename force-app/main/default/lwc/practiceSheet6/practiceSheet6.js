import { LightningElement,wire } from 'lwc';
import fetchingCaseRecords from '@salesforce/apex/AccountController.getCaseList';
export default class PracticeSheet6 extends LightningElement {
    data=[];
    caseid;
    subject;
    description;
    priority;
    status;
    createdDate;

    flag = false;
    summaryData = {New : 0 , Working : 0, Escalated : 0, Closed : 0,Total :0};
    caseColoumns = [{ label: 'Id', fieldName: 'Id' },
        { label: 'Subject', fieldName: 'Subject', type: 'text' }];
    @wire (fetchingCaseRecords) caseList({error,data}){
        if(data){
            this.data = data;
            data.forEach(element => {
                let a = element.Status;
                if(a == "New"){
                    this.summaryData.New++;
                }else if(a=="Escalated"){
                    this.summaryData.Escalated++;
                }else if(a=="Working"){
                    this.summaryData.Working++;
                }else if (a=="Closed"){
                    this.summaryData.Closed++;
                }

                this.summaryData.Total++;
            });
            console.log(JSON.stringify(this.summaryData));
            console.log(this.data);
        }else{

            console.log('Error');
            console.log(error);
        }
    };


    getSelectedId(event){
        const selectedRows = event.detail.selectedRows;
        
        for (let i = 0; i < selectedRows.length; i++){
            console.log("You selected: " + selectedRows[i].Id);
            this.caseid = selectedRows[i].Id;
            console.log(this.caseid);
            this.subject = selectedRows[i].Subject;
            this.priority = selectedRows[i].Priority;
            this.createdDate = selectedRows[i].CreatedDate;
            this.description = selectedRows[i].Description;
        }
        console.log(this.flag);
        this.flag = !this.flag;
    }
    
}