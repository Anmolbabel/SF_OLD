import { LightningElement,api,wire,track } from 'lwc';
import { getPicklistValues } from "lightning/uiObjectInfoApi";
import fetchingRecords from '@salesforce/apex/getPicklistValues.getValues'; 
import fetchingOppRecords from '@salesforce/apex/getOppRecords.getRecords'; 
import fetchingFields from '@salesforce/apex/getOppRecords.getFields';
import fetchingEditable from '@salesforce/apex/getOppRecords.getFields2';
import { updateRecord } from 'lightning/uiRecordApi';
import ModalDemoAllForm from './demoModal';

export default class CustomOpportunity extends LightningElement {
    //Got Field Name From App Builder
    @api pickListName='';
    pickListValues=[];
    errorMessage='';
    currentActivatedTab;
    dataList={};
    items=[];
    fieldsList=[];
    defaultSortDirection='asc';
    sortDirection='asc';
    sortedBy;
    draftValues=[];


    @wire(fetchingFields)
    fieldsData({error,data}){
        console.log('Running Wired');
        if(data){
            console.log('INside Data');
            this.dataList=(data);
            console.log(JSON.stringify(this.dataList));
            // for(let i=0;i<this.dataList.length;i++){
            //     this.items={label: this.dataList[i].label,fieldName: this.dataList[i].fieldPath};
            // }

            let count=0;
            this.dataList.forEach(element => {

                console.log(element);
                //console.log(element.isUpdateable());
                //console.log(element.isUpdateable());
                if(element.fieldName=='Name'){
                    
                    this.items=[...this.items,{label: element.fieldName,fieldName: 'opportunityLink',type: 'url',typeAttributes: { label: { fieldName: 'Name' }, target: '_blank' },editable:element.isUpdateable,sortable:true}];
                }else{
                    console.log(element.fieldName + '--->' + element.isUpdateable);
                    let a = (element.isUpdateable==='true');
                    this.items=[...this.items,{label: element.fieldName,fieldName: element.fieldName,editable:a,sortable:true}];
                }
                count++;
                this.fieldsList.push(element.fieldName);
                
            });
            
            console.log(JSON.stringify(this.items));
            console.log('FIelds List ' + this.fieldsList);
        }else if(error){
            console.log('Error  ' + error);
        }


    }


    @wire(fetchingEditable,{fields : '$fieldsList'})
    fieldEditable({data,error}){
        console.log('Ran Editable Wire');
        if(data){
            console.log(JSON.stringify(data));
        }
        if(error){
            console.log(error);
        }
    }



    

    data=[];

    connectedCallback(){
        //let a=this.pickListName;
        //this.pickListValues=fetchingRecords(a);
        console.log('Connnected');
        console.log(this.dataList);
        console.log(this.pickListName);
        console.log(this.pickListValues);
        this.pickListValues=fetchingRecords({'pickName': this.pickListName}).then(result=>{
            console.log(result);
            this.pickListValues=result;
            console.log('Updating Bool');
            this.showTabTwo=true;
        })
        .catch(error=>{
            this.errorMessage=error;
        })
        console.log(this.errorMessage);
        console.log(this.pickListValues);
    }
    renderedCallback(){
        console.log('Rendering');
        console.log(this.pickListName);
        
    }
    showTabTwo=false;

    handle(){
        
        //this.showTabTwo=true;
    }

    activatedTab(event){
        this.currentActivatedTab=event.target.label;
        
        fetchingOppRecords({'pickName':this.currentActivatedTab,'pick':this.pickListName,'fieldsList':this.fieldsList}).then(result=>{
            let data=result;
            data.forEach(res => {
                res.opportunityLink = '/' + res.Id;
            });
            this.data = data;
            console.log(result);
        })
    }


    async handleSave(event){
        console.log('Running Update');
        console.log(event.detail.draftValues);
        this.draftValues=event.detail.draftValues;
        //let records=event.detail.draftValues;   
        const recordInputs = this.draftValues.slice().map(draft => {
        const fields = Object.assign({}, draft);
        console.log(JSON.stringify(fields));
        return { fields };
        });
        console.log('recordInputs--> ' + JSON.stringify(recordInputs));
        // const recordInputs2 = {fields : recordInputs};
        // console.log(JSON.stringify(recordInputs2));
        // const updatePromises = recordInputs.map(recordInput => updateRecord(recordInput).then((record)=>{
        //     console.log(record);
        // }));
        // Promise.all(updatePromises)
        // updateRecord(recordInputs).then((record)=>{
        //     console.log(record);
        // })

        //recordInputs.map(recordInput => updateRecord(recordInput)); 
        const updatePromises = recordInputs.map(recordInput => updateRecord(recordInput));
        Promise.all(updatePromises).then(() => {
        console.log('record update success');
        this.draftValues=[];
        this.data =this.getData();
        });
    //     try {
    //   // Perform update operations for all draft records updateRecord uiRecordApi
    //   const updatePromises = recordInputs.map(recordInput => updateRecord(recordInput));
    //   Promise.all(updatePromises).then(() => {
    //     //display success toast message
        

    //     // Clear draft values after successful update
    //     this.draftValues = [];

    //     // Refresh the data table after clicking Save
    //   }).catch(error => {
    //     console.log(error);
    //   });
    // }catch(error){
    //   console.error(error);
    // }
  }

        // console.log('Running Update 2');
        // let updateRecordsArray=records.map(currItem =>{
        //     let fieldInput ={...currItem};
        //     console.log(fieldInput);
        //     return{
        //         fields:fieldInput
        //     };
        // });
        // console.log(JSON.stringify(updateRecordsArray));
        // console.log('Running Update 3');
        // this.draftValues=[];
        // updateRecordsArray.delete('id');
        // let updateRecordsArrayPromise=updateRecordsArray.map((currItem)=> updateRecord(currItem));
        // await Promise.all(updateRecordsArrayPromise);
        // console.log('Updated');

    onHandleSort(event) {
        console.log('Called SOrting');
        const { fieldName, sortDirection } = event.detail;
        console.log(fieldName);
        console.log(sortDirection);
        this.sortedBy=fieldName;
        this.sortDirection=sortDirection;

        this.sortBy(this.sortedBy,this.sortDirection);
        // const cloneData = [...this.data];

        // cloneData.sort(this.sortBy(sortedBy, sortDirection === 'asc' ? 1 : -1));
        // this.data = cloneData;
        // this.sortDirection = sortDirection;
        // this.sortedBy = sortedBy;
    }

    sortBy(field, direction) {
        console.log('Called INside Sorting');
        let sortResult = [...this.data];

        sortResult.sort((a,b)=>{
            let valueA = a[field];
            let valueB= b[field];
            console.log(valueA + '---' + valueB);

            if(typeof valueA === 'string' && typeof valueB === 'string'){
                valueA=valueA.toLowerCase();
                valueB=valueB.toLowerCase();

            }

            if(valueA>valueB){
                return direction === 'asc' ? 1:-1;
            }else if(valueB>valueA){
                return direction === 'asc' ? -1:1;
            }else{
                return 0;
            }
        });

        this.data=sortResult;
    }

    getData(){
        fetchingOppRecords({'pickName':this.currentActivatedTab,'pick':this.pickListName,'fieldsList':this.fieldsList}).then(result=>{
            let data=result;
            data.forEach(res => {
                res.opportunityLink = '/' + res.Id;
            });
            this.data = data;
            console.log(result);
        })
    }

    // Modall

    async handleDemoModal() {
        const result = await ModalDemoAllForm.open({
            // LightningModal
            size: 'medium',
            // this becomes 'label'
            heading: 'Edit Contact Information',
            description: 'Edit the contact information for Sales Opportunities',
            // ModalDemo
            options: [
                {
                    id: 1,
                    variant: 'neutral',
                    label: 'Close',
                    triggerCancel: true,
                },
                {
                    id: 2,
                    variant: 'neutral',
                    label: 'Disable Close Button',
                    toggleDisableClose: true,
                },
                {
                    id: 3,
                    variant: 'neutral',
                    label: 'Open Next Modal',
                    triggerSecondModal: true,
                },
                {
                    id: 4,
                    variant: 'brand',
                    label: 'Save Data',
                    triggerSubmit: true,
                },
            ],
        });
    }

}