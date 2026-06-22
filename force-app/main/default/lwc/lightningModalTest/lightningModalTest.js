import { LightningElement } from 'lwc';
import ModalDemo from './demo';
import { publish, createMessageContext } from "lightning/messageService";
import msgService from '@salesforce/messageChannel/newMessage__c';

export default class LightningModalTest extends LightningElement {
    async handleClick(){
        const result = await ModalDemo.open({
            // LightningModal
            size: 'large',
            // ModalDemo
            header: 'Select an Option',
            body: 'Select an option:',
            options: [
                { id: 1, label: 'Option 1' },
                { id: 2, label: 'Option 2' },
            ],
            ongetproduct: (e) =>{
                console.log(e.detail.value);
                console.log(JSON.stringify(e.detail));
                this.handle();
            }
        });
    }
    context = createMessageContext();
    handle(){
        console.log('IN create Context');
        this.message = "Okk";
        console.log('IN create Context ->' + this.message);
        const payload={message:this.message};
        console.log('IN create Context-->' + payload);
        publish(this.context,msgService,payload);
        console.log('Exit Create Context');
    }
}