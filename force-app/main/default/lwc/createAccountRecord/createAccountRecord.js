import { LightningElement } from 'lwc';
import createRec from '@salesforce/apex/createAccountFromLWC.createAccount';
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { NavigationMixin } from "lightning/navigation";
export default class CreateAccountRecord extends NavigationMixin(LightningElement)  {
    recordsid;
    handle(){
        let a = this.template.querySelector('[data-id="name"]').value;
        createRec({'name':a}).then(result=>{
            console.log(result);
            this.recordsid=result;
            console.log(this.recordsid);
            this.dispatchEvent(new ShowToastEvent({
                title: "title",
                variant:"success",
                message: "message{0}",
                messageData:[
                    {
                        url:'/'+result,
                        label: "Okk"
                    }
                ]
            }));
        })
        .catch(error=>{
            console.log(error);
        })
    }

    navigate(){
        console.log(this.recordsid);
        this[NavigationMixin.Navigate]({
      type: "standard__recordPage",
      attributes: {
        recordId: this.recordsid,
        actionName: "view",
      },
    });
    }

    showToast(){
        console.log('Running');
        this.dispatchEvent(new ShowToastEvent({
                title: "title",
                variant:"success",
                message: "message",
                
            }));
        console.log('Ran');
    }

}