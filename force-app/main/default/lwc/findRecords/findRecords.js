import { LightningElement,track } from 'lwc';
import fetchingRecords from '@salesforce/apex/getStudentRecords.getRecords';
export default class FindRecords extends LightningElement {
    @track records;
    errorMessage;
    handle(){
        let key=this.template.querySelector('[data-id="firstName"]').value;
        console.log(key);
        fetchingRecords({'name': key}).then(result=>{
            console.log(result);
            this.records=result;
        })
        .catch(error=>{
            this.errorMessage=error;
        })
        console.log(this.errorMessage);
    }
}