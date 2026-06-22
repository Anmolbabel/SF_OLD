import { LightningElement,wire,api } from 'lwc';
import getRecords from '@salesforce/apex/LeadController.getRecordsByTypes';
import { NavigationMixin } from 'lightning/navigation';
export default class DisplayLeads extends NavigationMixin(LightningElement){

    coloumns = [
  {
    label: "LeadName",
    fieldName: "Name",
  },
  {
    label: "Email",
    fieldName: "Email",
  },
  {
    label: "Company",
    fieldName: "Company",
  },
  {
    label: "Annual Revenue",
    fieldName: "AnnualRevenue",
  },
  {
    label: "Phone",
    fieldName: "Phone",
  },
];


    @api recordtype;
    @api recordtypeId;
    data=[];
    connectedCallback(){
        console.log("Record Type ----> " + this.recordtype);
        console.log("Record Type Id ---> " + this.recordtypeId);
        this.getData();
    }

    getData(){
        getRecords({ RecordType: this.recordtype })
		.then(result => {
            console.log("Imperative Data--> " + JSON.stringify(result));
            this.data = result;
			//this.accounts = result;
		})
		.catch(error => {
            console.log(error);
		})
    }

    renderedCallback() {
    console.log('In renderedCallback');
    console.log('recordId: ', this.recordtype); //undefined
}

    // @wire(getRecords,{RecordType: '$recordtype'}) wiredLeads(result) {
    // console.log('Ran Once More');
    // this.leadRefreshProp=result;
    // if (result.error) {
    //   console.log(error);
    // } else if (result.data) {
    //     console.log('Indata');
    //   this.data = result.data;
    //   console.log('Data Updated');
    //   console.log('Data----> ' +JSON.stringify( this.data));
    //   };
    // }

    async handleClick(){
        console.log("Yooo");

        console.log("INside method");
      // const defaultValues = encodeDefaultFieldValues({
      //       RecordType : event.target.title,
      //   });
        //console.log('Default----> ' + defaultValues);
        console.log("Navigating");
        // Navigate to the Account home page

        const myPromise = new Promise((resolve, reject) => {
          this[NavigationMixin.Navigate]({
        type: "standard__objectPage",
        attributes: {
            objectApiName: "Lead",
            actionName: "new",
        },
        state : {
        navigationLocation: 'RELATED_LIST',
        recordTypeId: this.recordtypeId
        }
        })
        });

        myPromise.then(this.getData).catch(console.log("Unable to Get Data"))

    }
}