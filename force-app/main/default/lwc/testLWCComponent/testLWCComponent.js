import { LightningElement } from 'lwc';

export default class TestLWCComponent extends LightningElement {
    handleChange(){
        console.log("Changed");
    }
}