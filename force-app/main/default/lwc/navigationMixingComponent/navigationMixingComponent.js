// It displays how to add a navigation mixing in a component and by using the State : {navigationLocation: 'RELATED_LIST'} then 
// we can prevent the reocord to open on click on save in the navigation mixing

// Now what if i want to show the default values in field in navigation mixing?
import { encodeDefaultFieldValues } from "lightning/pageReferenceUtils";
// To dislay deffault fields we use encode Default fields Values to encode the values and then pass those values in 'State' in 
// navigation mixing

// We can also generate url of record pages in navigation mixing using NavigationMixin.GenerateUrl

import { LightningElement } from 'lwc';
import { NavigationMixin } from "lightning/navigation";

export default class NavigationMixingComponent extends NavigationMixin(LightningElement) {

    navigateToObjectHome() {
        const defaultValues = encodeDefaultFieldValues({
            Name: "Anmol",
        });
        console.log("Navigating");
        // Navigate to the Account home page
        this[NavigationMixin.Navigate]({
        type: "standard__objectPage",
        attributes: {
            objectApiName: "Account",
            actionName: "new",
        },
        state : {
        navigationLocation: 'RELATED_LIST',
        defaultFieldValues: defaultValues,
        }
        });
  }

  recordPageUrl;
  genrateUrl(){
    console.log("Generating URL");
    this[NavigationMixin.GenerateUrl]({
      type: "standard__recordPage",
      attributes: {
        recordId: "003fj00000jcMGvAAM",
        actionName: "view",
      },
    }).then((url) => {
      this.recordPageUrl = url;
      console.log(this.recordPageUrl);
    });


    
  }

  google(){
    const pageref = {
            type: 'standard__webPage',
            attributes: {
                url: 'https://www.google.com/'
            }
        };

        this[NavigationMixin.Navigate](pageref);
  }

}