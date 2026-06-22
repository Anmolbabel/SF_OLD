import { LightningElement,wire } from 'lwc';
import {getObjectInfo,getPicklistValues} from "lightning/uiObjectInfoApi";
import RATING from "@salesforce/schema/Account.Rating";
import ACC_OBJECT from "@salesforce/schema/Account";
import getRecords from '@salesforce/apex/AccountController.getAccountData';
import getContactRecords from '@salesforce/apex/ContactController.getRecords';


export default class PracticePaperDAPSeptember2023 extends LightningElement {
    flag = false;
    contactflag = false;
    accountColoumns = [
                        {label: "Account Name",fieldName: "Name"},
                        {label: "Industry",fieldName: "Industry"},
                        {label: "Website",fieldName: "Website"},
                        {label: "Phone",fieldName: "Phone"},
                        {label: "Rating",fieldName: "Rating"}
                        ];

    contactColoumns = [
                        {label: "Name",fieldName: "Name"},
                        {label: "Account Name",fieldName: "AccountName"},
                        {label: "D.O.B",fieldName: "Birthdate"},
                        {label: "Email",fieldName: "Email"},
                        {label: "Mobile",fieldName: "MobilePhone"},
                        {label: "Department",fieldName: "Rating"},
                        {label : "File", fieldName : "button"}
                        ];

    pickListOptions =[];
    accountData=[];
    contactData = [];
    @wire(getObjectInfo,{
            objectApiName : ACC_OBJECT
    }) objectInfo;
    @wire(getPicklistValues,{
        recordTypeId : "$objectInfo.data.defaultRecordTypeId",
        fieldApiName : RATING
    })wiredPicklist({data,error}){
        if(data){
            this.pickListOptions=data.values;
        }else if(error){
            console.log('Error While Loading ---> ',error);
        }
    }
    
    

    handleClick(){
        console.log("Account Name--> " + this.template.querySelector('[data-id="accname"]').value);
        console.log("Industry  --> " + this.template.querySelector('[data-id="industry"]').value);
        console.log("Rating ----> " + this.template.querySelector('[data-id="rating"]').value);
        let accName =this.template.querySelector('[data-id="accname"]').value;
        let industry = this.template.querySelector('[data-id="industry"]').value;
        let rating = this.template.querySelector('[data-id="rating"]').value;

        this.getAccountData(accName,industry,rating);
        
    }

    getAccountData(accName,industry,rating){
        let filters = {Name : '', Industry : '' , Rating : ''};

        if(accName !=null){
            filters.Name = accName;
        }
        if(industry !=null){
            filters.Industry = industry;
        }

        if(rating != undefined){
            filters.Rating = rating;
        }
        console.log("Filters ---> " + JSON.stringify(filters));
        getRecords({filters : filters})
        .then((result)=>{
            this.accountData = result;
            console.log("Result---> " + JSON.stringify(result));
            //console.log("Calling child");
            this.contactflag = true;
            let originLink = window.location.origin;
            this.accountData.forEach(element=>{
                element.hrefLink = originLink + "/" + element.Id;
            });
            // this.template.querySelector('[data-id="contact"]')
            // this.template.querySelectorAll('c-custom-datatable-for-september2023').forEach(element => {
            //     console.log(JSON.stringify(element.id));
            // });
            // console.log("Called child")
        }).catch((error)=>{
            console.log(error);
        });
        
        
        
        console.log("Data After Updation ---> " + JSON.stringify(this.accountData));
    }

    getContacts(accId){
        getContactRecords({AccountId : accId})
        .then((result)=>{
            this.contactData = result;
            console.log("Contacts Data ---> " + result);
        }).catch((error)=>{
            console.log(error);
        })
        if(!this.flag){
            this.flag=true;
        }
    }

    handleData(event){
        console.log("Inside Handle Data");
        console.log("Data ----> " + JSON.stringify(event.detail));
        this.getContacts(event.detail);
    }
}