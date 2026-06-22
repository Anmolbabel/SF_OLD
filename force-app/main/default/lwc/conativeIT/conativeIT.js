import { LightningElement,wire } from 'lwc';
import getRecords from '@salesforce/apex/LeadController.getRecords';
import { NavigationMixin } from 'lightning/navigation';
export default class ConativeIT extends NavigationMixin(LightningElement) {

    data=[];
    leadRefreshProp;
    connectedCallback(){
        console.log('YOoo');
    }
    @wire(getRecords) wiredLeads(result) {
    console.log('Ran Once More');
    this.leadRefreshProp=result;
    if (result.error) {
      console.log(error);
    } else if (result.data) {
        console.log('Indata');
      this.data = result.data;
      console.log('Data Updated');
      console.log('Data----> ' +JSON.stringify( this.data));
      };
    }

    handle(){
      console.log("Clicked Search");
      var compDefinition = {
          componentDef: "c:searchComponent",
          
        };
        // Base64 encode the compDefinition JS object
        var encodedCompDef = btoa(JSON.stringify(compDefinition));
        this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes: {
                  url: 'https://orgfarm-5103234a95-dev-ed.develop.lightning.force.com/one/one.app#' + encodedCompDef
            }
      });      
      // this[NavigationMixin.Navigate]({
      //       type: "standard__component",
      //       attributes: {
      //           componentName: "c__searchComponent"
      //       },
      //       state: {
      //           c__propertyValue: '500'
      //       }
      //   });
    }

    handleClick(event){
      console.log('YOoo');
      let recordTypeId;
      console.log(JSON.stringify(event.target.title));
      if(event.target.title == 'Sales Manual Lead'){
        recordTypeId = '012fj000004ekHxAAI'
      }else if(event.target.title == "Channel Onboarding"){
        recordTypeId = '012fj000004ekJZAAY'
      }else{
        recordTypeId = '012fj000004ekLBAAY'
      }
      console.log(event.target.title);
      var compDefinition = {
          componentDef: "c:displayLeads",
          attributes:{
            recordtype : event.target.title,
            recordtypeId : recordTypeId
          }
        };
      var encodedCompDef = btoa(JSON.stringify(compDefinition));
        this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes: {
                  apiName: 'displayLeads',
                  url: 'https://orgfarm-5103234a95-dev-ed.develop.lightning.force.com/one/one.app#' + encodedCompDef
            },
      }); 

    }

    handleDemoModal(event){
      console.log("INside method");
      let recordTypeId;
      console.log(JSON.stringify(event.target.title));
      if(event.target.title == 'Sales Manual Lead'){
        recordTypeId = '012fj000004ekHxAAI'
      }else if(event.target.title == "Channel Onboarding"){
        recordTypeId = '012fj000004ekJZAAY'
      }else{
        recordTypeId = '012fj000004ekLBAAY'
      }
      // const defaultValues = encodeDefaultFieldValues({
      //       RecordType : event.target.title,
      //   });
        //console.log('Default----> ' + defaultValues);
        console.log("Navigating");
        // Navigate to the Account home page
        this[NavigationMixin.Navigate]({
        type: "standard__objectPage",
        attributes: {
            objectApiName: "Lead",
            actionName: "new",
        },
        state : {
        navigationLocation: 'RELATED_LIST',
        recordTypeId: recordTypeId
        }
        });

    }

  }