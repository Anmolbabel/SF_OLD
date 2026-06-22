import { LightningElement } from 'lwc';
import { deleteRecord } from 'lightning/uiRecordApi';
import { refreshApex } from "@salesforce/apex";
import getRec from '@salesforce/apex/getStudentRecords.getRecord';
    // const columns =[
    //     {label:'Name',fieldName:'name',type:'url'},
    //     {label:'Phone',fieldName:'phone',type:'phone'}
    // ]
//     const columns = [
//     { label: 'Label', fieldName: 'name' },
//     { label: 'Website', fieldName: 'website', type: 'url' },
//     { label: 'Phone', fieldName: 'phone', type: 'phone' },
//     { label: 'Balance', fieldName: 'amount', type: 'currency' },
//     { label: 'CloseAt', fieldName: 'closeAt', type: 'date' },
// ];
    const actions = [
    { label: 'Show details', name: 'show_details' },
    { label: 'Delete', name: 'delete' },
];
export default class CustomDatatable extends LightningElement {
    draftValues=[];
    rowOffset=0;
     
    columns =[
        {label: 'Name',fieldName: 'Name',type: 'text'},
        {label: 'Phone',fieldName: 'Phone',type: 'phone'}
    ]

    columns2 =[
        {label: 'Name',fieldName: 'Name',type: 'text',editable:true},
        {label: 'Phone',fieldName: 'Phone',type: 'phone',editable : true},
        {
            type: 'action',
            typeAttributes: { rowActions: actions }
        }
    ]


    data=[];
    flag=true;
    renderedCallback(){

        console.log('Rendering');
        if(this.flag){
            getRec().then(result=>{
            this.data=result;
        });
        this.flag=false;
        }
        
        
    }

    handleRowAction(event){
        const actionName = event.detail.action.name;
        const row = event.detail.row;
        switch(actionName){
            case 'delete':
                this.deleteRow(row);
                deleteRecord(row.Id);
                console.log('Deleted');
                break;
            case 'show_details':
                this.showDetails(row);
                break;
            default:
            
        }
    }

    deleteRow(row){
        const id = row.Id;
        const index = this.findRowByIndex(id);
        console.log(index);
        if(index!==-1){
            this.data = this.data.slice(0,index).concat(this.data.slice(index+1));
        }
        // console.log(row.Id);
        // const id=row;
        // console.log(id);
    }

    showDetails(row){
        const{id}=row;
        console.log(id);
    }

    findRowByIndex(id){
        let ret=-1;
        console.debug('Finding INdex');
        this.data.some((row,index)=>{
            if(row.Id==id){
                ret=index;
                return true;
            }
            return false;
        });
        console.log(ret);
        return ret;
    }
    deletionList;
    selectedRow(event){
        this.deletionList = event.detail.selectedRows;
    }
    
    deleteRecords(){
        for(let i=0;i<this.deletionList.length;i++){
            console.log(this.deletionList[i].Id);
            console.log('deleting Records');
            deleteRecord(this.deletionList[i].Id);
            console.log('Deleted Records');
        }
    }

    async handleSave(event) {
        console.log(event.detail.draftValues);
        this.draftValues=event.detail.draftValues;
        console.log(this.draftValues);
    // Convert datatable draft values into record objects
    const records = this.draftValues.slice().map((draftValue) => {
      const fields = {...draft};
      return { fields };
    });
    console.log(JSON.stringify(fields));
    // Clear all datatable draft values
    this.draftValues = [];

    try {
      // Update all records in parallel thanks to the UI API
      const recordUpdatePromises = records.map((record) => updateRecord(record));
      await Promise.all(recordUpdatePromises);

      // Report success with a toast
      this.dispatchEvent(
        new ShowToastEvent({
          title: "Success",
          message: "Contacts updated",
          variant: "success"
        })
      );
      await refreshApex(this.contacts);
    } catch (error) {
      this.dispatchEvent(
        new ShowToastEvent({
          title: "Error updating or reloading contacts",
          message: error.body.message,
          variant: "error"
        })
      );
    }
  }
    
}