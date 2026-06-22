import { LightningElement } from 'lwc';
import { publish, createMessageContext } from "lightning/messageService";
import msgService from '@salesforce/messageChannel/newMessage__c';

export default class PublishComponent extends LightningElement {
    message;
    context = createMessageContext();
    handle(){
        console.log('IN create Context');
        this.message = this.template.querySelector('.lastName').value;
        console.log('IN create Context ->' + this.message);
        const payload={message:this.message};
        console.log('IN create Context-->' + payload);
        publish(this.context,msgService,payload);
        console.log('Exit Create Context');
    }
}