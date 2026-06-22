import { api } from 'lwc';
import LightningModal from 'lightning/modal';
import { subscribe, createMessageContext,unsubscribe } from "lightning/messageService";
import msgService from '@salesforce/messageChannel/newMessage__c';
export default class ModalDemo extends LightningModal {
    @api header = 'Select an Option';
    @api body = 'Select an option:';
    @api options = [];
    _check;

    context=createMessageContext();
    set check(value){
        this._check = value;
    }
    receivedData = "Hmm";
    connectedCallback(){
        console.log('In Connected Call');
        this.sub=subscribe(this.context,msgService,(message)=>{
            console.log(message.message);
            this.handleMessage(message);
        });
        console.log('Subscribed');  
        //UNsubcribing at the same time  will result in not receiving of data
        
        console.log('Exit Connected Call');
    }

    handleMessage(message){
        console.log("Inside Handle Message ---> " + message.message);
    }

    disconnectedCallback(){
        unsubscribe(this.sub);
        console.log('Unsubscribed');
        this.sub=null;
        console.log('Disconnected Call Back Ran');
    }

    handleOptionClick(e) {
        console.log('Dispatching Event');
        this.dispatchEvent(new CustomEvent('getproduct', {
            detail: {

                value : "Yoo",
            }
        }));

        console.log("Dispatched Event");

        
        // const { target } = e;
        // this.close(parseInt(target.dataset.id, 10));
    }

    

    // Optional override default 'medium' size
    // @api size = 'large';
}