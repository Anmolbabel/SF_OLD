/* myDatatable.js */
import { LightningElement, wire, track } from "lwc";
import getAccountList from "@salesforce/apex/AccountController.getAccountList";
import {getObjectInfo,getPicklistValues} from "lightning/uiObjectInfoApi";
import ACC_OBJECT from "@salesforce/schema/Account";
import INDUSTRY from "@salesforce/schema/Account.Industry";
import { updateRecord } from 'lightning/uiRecordApi';
import { refreshApex } from '@salesforce/apex';
const COLS = [
  {
    label: "Account Name",
    fieldName: "Name",
    editable : "true",
    
  },
  {
    label: "Industry",
    fieldName: "Industry",
    type : "customPicklist",
    editable:"true",
    typeAttributes : {
        options : {fieldName : "pickListOption"},
        value : {fieldName : "Industry"},
        context : {fieldName : "Id"}
    },
    cellAttributes: {
      class: { fieldName: "industryColor" },
    },
  },
  {
    label: "Employees",
    type: "customNumber",
    fieldName: "NumberOfEmployees",
    editable : "true",
    typeAttributes: {
      status: { fieldName: "status" },
    },
    cellAttributes: {
      class: "slds-theme_alert-texture",
    },
  },
];

export default class AccountDataTable extends LightningElement {
  columns = COLS;
  @track accounts = [];
  @track paginatedData = [];
  pickListOptions=[];
  draftValues=[];
  start=0;
  end=1;
  @track accountRefreshProp;
  @wire(getAccountList,{
    pickList : "$pickListOptions"
  })
  wiredAccounts(result) {
    console.log('Ran Once More');
    this.accountRefreshProp=result;
    if (result.error) {
      console.log(error);
    } else if (result.data) {
      
      this.accounts = result.data.map((record) => {
        let pickListOption = this.pickListOptions; 
        let industryColor = record.Industry === "Energy" ? "slds-text-color_success" : "";
        let status = record.NumberOfEmployees > 10000 ? "utility:ribbon" : "";
        return { ...record, industryColor: industryColor, status: status,pickListOption : pickListOption };
      });
      this.paginatedData = this.accounts.slice(this.start,this.end);
    }
  }

  @wire(getObjectInfo,{
    objectApiName : ACC_OBJECT
  }) objectInfo;

  @wire(getPicklistValues,{
    recordTypeId : "$objectInfo.data.defaultRecordTypeId",
    fieldApiName : INDUSTRY
  })wiredPicklist({data,error}){
    if(data){
        this.pickListOptions=data.values;
    }else if(error){
        console.log('Error While Loading ---> ',error);
    }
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
        
        const updatePromises = recordInputs.map(recordInput => updateRecord(recordInput));
        Promise.all(updatePromises).then(() => {
        console.log('record update success');
        this.draftValues=[];
        refreshApex(this.accountRefreshProp);
        });
        console.log('Starting Refresh');
          

        console.log('Refreshed');
      }

      handle(){

        if(this.start<this.accounts.length){
          this.start++;
        this.end++;
        this.paginatedData = this.accounts.slice(this.start,this.end);
        console.log(this.paginatedData);
        }
        
      }
      handlePrevious(){
        if(this.end>1){
          this.start--;
          this.end--;
          this.paginatedData = this.accounts.slice(this.start,this.end);
          console.log(this.paginatedData);
        }
      }
}