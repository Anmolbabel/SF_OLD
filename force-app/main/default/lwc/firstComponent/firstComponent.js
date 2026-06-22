import { LightningElement,api,track,wire } from 'lwc';
import studentRecords from '@salesforce/apex/getStudentRecords.getRecords';
export default class FirstComponent extends LightningElement {
    @api recordId;
    @wire(studentRecords) stdRecords;
    a='Anmol';
    flag=true;
    e="firstName";
    handle(){
        console.log(this.stdRecords.data);
        console.log(this.a);
        let b= this.template.querySelector(`[data-id=${this.e}]`).value;
        console.log(b);
        this.flag=false;
        console.log(this.recordId);
    }
    renderedCallback(){
        console.log('renderned Parent');
        console.log(this.recordId);
    }
}