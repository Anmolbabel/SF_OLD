import { LightningElement,wire } from 'lwc';
import getRecords from '@salesforce/apex/AccountController.getRecordsOfAccount';
export default class PracticePaperDAPMarch2023 extends LightningElement {
    gridColumns =  [
                {
                    type: 'text',
                    fieldName: 'Name',
                    label: 'Account Name',
                    initialWidth: 300,
                },
                {
                    type: 'number',
                    fieldName: 'NumberOfEmployees',
                    label: 'Employees',
                },
                {
                    type: 'phone',
                    fieldName: 'Phone',
                    label: 'Phone Number',
                },
                {
                    type: 'text',       
                    fieldName: 'Owner',
                    label: 'Account Owner',
                    typeAttributes: {
                        label: { fieldName: 'accountOwnerName' },
                    },
                },
                {
                    type: 'text',
                    fieldName: 'BillingAddress',
                    label: 'Billing City',
                },
            ];
    
    gridData = [
    {
        name: '125313-7j',
        accountName: 'Dach-Welch',
        phone: '837-555-0100',
    },
    {
        name: '584996-s7',
        accountName: 'Corkery-Windler',
        phone: '837-555-0100',
        _children: [
            {
                name: '747773-jw',
                accountName: 'Corkery-Abshire',
                phone: '837-555-0100',
            },
            {
                name: '377526-zg',
                accountName: 'Robel, Friesen and Flatley',
                phone: '837-555-0100',
                _children: [
                    {
                        name: '955330-wp',
                        accountName: 'Donnelly Group',
                        phone: '837-555-0100',
                    },
                    {
                        name: '343693-9x',
                        accountName: 'Kshlerin Group',
                        phone: '837-555-0100',
                    },
                ],
            },
            {
                name: '638483-y2',
                accountName: 'Bruen, Steuber and Spencer',
                phone: '837-555-0100',
            },
        ],
    },
    {
        name: '306979-mx',
        accountName: 'Spinka LLC',
        phone: '837-555-0100',
    },
    {
        name: '066195-o1',
        accountName: 'Koelpin LLC',
        phone: '837-555-0100',
        _children: [],
    },
];
    wiredData = [];
    @wire (getRecords) wiredData({error,data}){
        if(data){

            this.wiredData = JSON.parse(JSON.stringify(data));
            let count =0;
            //this.wiredData = Object.assign({}, data);
            console.log(JSON.stringify(data));
            // data.forEach(element => {
            //     console.log(element);
            // });  
            //this.handleData();
            this.wiredData.forEach(element=>{
                element['secondTime'] = false;
                if(element.BillingAddress != undefined)
                    element.BillingAddress = element.BillingAddress.city;
                element.Owner = element.Owner.Name
            })
            this.wiredData.forEach(element => {

                if(element.ParentId != null){
                    let temp = this.wiredData.filter(t=> t.Id == element.ParentId);
                    if(!temp[0].secondTime){
                       temp[0]['_children'] = []; 
                       temp[0]['_children'].push(element); 
                       temp[0]['secondTime'] = true; 
                    }else{
                       temp[0]['_children'].push(element); 
                    }
                    
                    
                    console.log("Temp----> " + JSON.stringify(temp));
                    
                    // this.wiredData.forEach(parentElement=>{
                        
                    //     if(parentElement.Id == element.ParentId){
                    //         parentElement['_children'] = [element];
                    //         this.wiredData.splice(count,1);
                    //         console.log("Parent Element----> " + JSON.stringify(parentElement));
                    //     }
                        
                    // })

                    // let temp = data.filter(temp=> temp.Id == element.ParentId);
                    // temp['_children']=[element];
                    // console.log("Filtered Data----> " + JSON.stringify(temp));
                    // let temp2 = data.filter(temp=> temp.Id == element.ParentId);
                    // console.log("Filter Data 2 ----> " + JSON.stringify(temp2));
                }

                
                
            });

            this.wiredData.forEach(element=>{
                    if(element.ParentId!= null){
                        this.wiredData.splice(count,1)
                    }
                    count++;
                })
            //console.log(JSON.stringify(data));
        }
    }

    handleData(){
        
        this.wiredData.forEach(element=>{
            console.log(element);
        })
    }
    
}