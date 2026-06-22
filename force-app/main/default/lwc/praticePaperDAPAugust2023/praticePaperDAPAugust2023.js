import { LightningElement } from 'lwc';

export default class PraticePaperDAPAugust2023 extends LightningElement {
    flag;
    handleActive(event){
        if(event.target.label=="SIP"){
            this.flag=true;
        }else{
            this.flag = false;
        }
        console.log(JSON.stringify(event.target.label)  + "----> " + this.flag);
    }
}