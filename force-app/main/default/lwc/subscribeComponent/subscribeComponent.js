import { LightningElement } from 'lwc';
import { subscribe, createMessageContext,unsubscribe } from "lightning/messageService";
import msgService from '@salesforce/messageChannel/newMessage__c';
export default class SubscribeComponent extends LightningElement {
    receivedData='Nothing Yet';
    context=createMessageContext();
    sub=null;
    connectedCallback(){
        console.log('In Connected Call');
        this.sub=subscribe(this.context,msgService,(message)=>{
            console.log(message.message);
            this.receivedData=message.message;
        });
        console.log('Subscribed');  
        //UNsubcribing at the same time  will result in not receiving of data
        
        console.log('Exit Connected Call');
    }
    disconnectedCallback(){
        unsubscribe(this.sub);
        console.log('Unsubscribed');
        this.sub=null;
        console.log('Disconnected Call Back Ran');
    }
}