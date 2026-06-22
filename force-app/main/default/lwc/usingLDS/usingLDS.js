import { LightningElement } from 'lwc';
import { createRecord,deleteRecord } from 'lightning/uiRecordApi';
export default class UsingLDS extends LightningElement {
    recId;
    handle(){
        let b=this.template.querySelector('.lastName').value;
        let data={
            "apiName":"Account",
            "fields":{
                "Name":b
            }
        }

        createRecord(data).then(r=>{
            //console.log(r);
            console.log(r.id);
            this.recId=r.id;
        });
    }

    handle2(){
        console.log('Deleting Record');
        deleteRecord(this.recId);
        console.log('Deleted Record');
    }
}