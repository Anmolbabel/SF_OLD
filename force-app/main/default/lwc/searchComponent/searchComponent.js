import { LightningElement,wire } from 'lwc';
import getRecords from '@salesforce/apex/LeadController.getRecordsImp';



export default class SearchComponent extends LightningElement {
    coloumns = [
  {
    label: "LeadName",
    fieldName: "nameURL",
    type: 'url',typeAttributes: { label: { fieldName: 'Name' }, target: '_blank' }
    
  },
];
    data=[];
    connectedCallback(){
        console.log('Get Data---> ');

    }

    getData(event){
        console.log(event.detail.value);
        let searchKey = event.detail.value;
        getRecords({ name: searchKey })
		.then(result => {
            let rows = JSON.parse(JSON.stringify(result));

					for( let i = 0; i < rows.length; i++ ) {  
                        let dataParse = rows[i];
                        dataParse.nameURL = "/" + dataParse.Id;
					}
            this.data = rows;
		})
		.catch(error => {

            console.log(error);
		})

        console.log(JSON.stringify(this.data));
    }

    
}