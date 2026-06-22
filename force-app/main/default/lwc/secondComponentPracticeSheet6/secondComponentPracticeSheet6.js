import { LightningElement ,api} from 'lwc';

export default class SecondComponentPracticeSheet6 extends LightningElement {
    
    @api caseid;
    @api subject;
    @api description;
    @api priority;
    @api status;
    @api createddate;
}