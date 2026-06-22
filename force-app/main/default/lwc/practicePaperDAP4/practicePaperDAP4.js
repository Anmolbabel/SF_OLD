import { LightningElement,wire,track } from 'lwc';
import getDocs from '@salesforce/apex/DocumentController.getRecords';
import {getObjectInfo,getPicklistValues} from "lightning/uiObjectInfoApi";
import DOCUMENT_OBJECT from '@salesforce/schema/Document__c';
import DocumentType from "@salesforce/schema/Document__c.Document_Type__c"
export default class PracticePaperDAP4 extends LightningElement {   

    data =[];
    dataToShow=[];
    @track sortBy;
    @track sortDirection;
    pickListOptions=[];
    value;
    validValue;
    filters = {year : "",documentType : 'All', isValid  : 'All'}
    validOptions = [
            { label: "True", value: "true" },
            { label: "False", value: "false" }
        ];

    coloumn = [
        { label: 'Title', fieldName: 'Name' },
        { label: 'Valid From', fieldName: 'Valid_From_Date__c',sortable : true },
        { label: 'Valid To', fieldName: 'Valid_To_Date__c', sortable : true },
        { label: 'Document Type', fieldName: 'Document_Type__c' },
        { label: 'isValid', fieldName: 'isValid__c' },
    ];

    year = [];
    @wire (getDocs) wiredRecords(result){
        if(result.data){
            this.data = result.data;
            result.data.forEach(element => {
            let a = element.Valid_From_Date__c;
            a = a.substring(0, a.indexOf("-"));
            if(!this.year.includes(a)){
                console.log("Year to Put ---> " + a);
                this.year = [...this.year, a];  
            }
            
            });
            console.log(JSON.stringify(result.data));
        }else{
            console.log("Error---> " + result.error);
        }

        
    }

    @wire(getObjectInfo,{
        objectApiName : DOCUMENT_OBJECT
    }) objectInfo;

    @wire(getPicklistValues,{
        recordTypeId : "$objectInfo.data.defaultRecordTypeId",
        fieldApiName : DocumentType
    })wiredPicklist({data,error}){
        if(data){
            this.pickListOptions=data.values;
            console.log(JSON.stringify(data.values));
        }else if(error){
            console.log('Error While Loading ---> ',error);
        }
    }

    handleClick(){
        console.log(JSON.stringify(this.year));
    }

    handleSectionToggle(event){
        this.dataToShow=[];
        const openSections = event.detail.openSections;
        console.log(openSections);
        this.filters.year = event.detail.openSections;
        this.filterData();
        // this.data.forEach(element => {
        //     let a = element.Valid_From_Date__c;
        //     a = a.substring(0, a.indexOf("-"));
        //     if(a == openSections){
        //         console.log('a-->' + a + '  Open Section---> ' + openSections);
        //         this.dataToShow = [...this.dataToShow,element];
        //     }
        // });

    }

    filterData(){
        this.dataToShow = [];
        console.log('Inside Filter Data');
        this.data.forEach(element => {
            let a = element.Valid_From_Date__c;
            a = a.substring(0, a.indexOf("-"));
            let check = "No";
            if(element.isValid__c == true){
                check="Yes";
            }
            console.log(this.filters.year);
            if(a == this.filters.year){
                console.log('a-->' + a );
                if(this.filters.documentType=='All' ){
                    if(this.filters.isValid == 'All'){
                        this.dataToShow = [...this.dataToShow,element];
                    }else if(this.filters.isValid == element.isValid__c){
                        this.dataToShow = [...this.dataToShow,element];
                    }
                }else if(this.filters.documentType == element.Document_Type__c){
                    if(this.filters.isValid == 'All'){
                        this.dataToShow = [...this.dataToShow,element];
                    }else if(this.filters.isValid == element.isValid__c){
                        this.dataToShow = [...this.dataToShow,element];
                    }
                }  
            }
        });
    }



    doSorting(event) {
        this.sortBy = event.detail.fieldName;
        this.sortDirection = event.detail.sortDirection;
        this.sortData(this.sortBy, this.sortDirection);
    }

    sortData(fieldname, direction) {
        let parseData = JSON.parse(JSON.stringify(this.dataToShow));
        // Return the value stored in the field
        let keyValue = (a) => {
            return a[fieldname];
        };
        // cheking reverse direction
        let isReverse = direction === 'asc' ? 1: -1;
        // sorting data
        parseData.sort((x, y) => {
            x = keyValue(x) ? keyValue(x) : ''; // handling null values
            y = keyValue(y) ? keyValue(y) : '';
            // sorting values based on direction
            return isReverse * ((x > y) - (y > x));
        });
        this.dataToShow = parseData;
    }   

    tempData = [];
    handleChange(event){
        this.value = event.detail.value;
        console.log(JSON.stringify(event.target));
        //console.log(this.value);

        // this.tempData=[];
        // this.dataToShow.forEach(element=>{
        //     console.log('Inside For Each  -->> '+ element.Document_Type__c);
        //     let a = element.Document_Type__c;
        //     if(a == event.detail.value){

        //         this.tempData = [...this.tempData , element];
        //     }
        // });

        // console.log(JSON.stringify(this.tempData));

        // this.dataToShow = this.tempData;

        this.filters.documentType = this.value;
        console.log(JSON.stringify(this.filters));
        this.filterData();

    }

    handleValidChange(event){
        this.validValue = event.detail.value;
        console.log(this.validValue);
        this.filters.isValid = ("true" == this.validValue);
        //this.filters.isValid = this.validValue;
        console.log(JSON.stringify(this.filters));
        this.filterData();
    }

}