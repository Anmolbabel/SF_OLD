import { LightningElement } from 'lwc';

export default class AccordionTest extends LightningElement {
    activeSections;
    handleSectionToggle(){
        this.activeSections="B";
        console.log(this.activeSections);
        console.log('INside Functon');
    }
}