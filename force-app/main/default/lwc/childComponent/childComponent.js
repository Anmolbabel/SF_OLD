import { LightningElement,api } from 'lwc';

export default class ChildComponent extends LightningElement {
    sendData={'Name':''};
    handle(){
        console.log('inside child hande()');
        this.sendData.Name=this.template.querySelector('[data-id="firstName"]').value;
        console.log('this.sendData: ', this.sendData);
        const newEvent = new CustomEvent("sendvar",{detail : this.sendData});
        console.log('this.sendData: ', this.sendData);
        this.dispatchEvent(newEvent);
        console.log('after dispatch event in child handle()');
    }
}