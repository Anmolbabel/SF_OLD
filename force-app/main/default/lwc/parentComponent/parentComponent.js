import { LightningElement } from 'lwc';

export default class ParentComponent extends LightningElement {
    json = [
    {
        "year": "2011",
        "docs": [
            {
                "Id": "a0Pfj000001MbWbEAK",
                "Name": "DL",
                "Document_Type__c": "Identity",
                "isActive__c": false,
                "ValidFromYear__c": "2011",
                "ValidToYear__c": "2030",
                "icon": "utility:preview"
            }
        ]
    },
    {
        "year": "2016",
        "docs": [
            {
                "Id": "a0Pfj000001Mj17EAC",
                "Name": "Laptop Bll",
                "Document_Type__c": "Company",
                "isActive__c": true,
                "ValidFromYear__c": "2016",
                "ValidToYear__c": "2026",
                "icon": "utility:preview"
            }
        ]
    },
    {
        "year": "2020",
        "docs": [
            {
                "Id": "a0Pfj000001KctNEAS",
                "Name": "Home loan document",
                "Document_Type__c": "Property",
                "isActive__c": true,
                "ValidFromYear__c": "2020",
                "ValidToYear__c": "2035",
                "icon": "utility:preview"
            }
        ]
    },
    {
        "year": "2022",
        "docs": [
            {
                "Id": "a0Pfj000001KclJEAS",
                "Name": "Aadhar Card",
                "Document_Type__c": "Identity",
                "isActive__c": true,
                "ValidFromYear__c": "2022",
                "ValidToYear__c": "2030",
                "icon": "utility:preview"
            },
            {
                "Id": "a0Pfj000001Kh1pEAC",
                "Name": "PAN Card",
                "Document_Type__c": "Identity",
                "isActive__c": true,
                "ValidFromYear__c": "2022",
                "ValidToYear__c": "2033",
                "icon": "utility:preview"
            },
            {
                "Id": "a0Pfj000001KhMoEAK",
                "Name": "Driving Licence",
                "Document_Type__c": "Identity",
                "isActive__c": false,
                "ValidFromYear__c": "2022",
                "ValidToYear__c": "208",
                "icon": "utility:preview"
            },
            {
                "Id": "a0Pfj000001LCtjEAG",
                "Name": "nocc",
                "Document_Type__c": "College",
                "isActive__c": false,
                "ValidFromYear__c": "2022",
                "ValidToYear__c": "2029",
                "icon": "utility:preview"
            },
            {
                "Id": "a0Pfj000001LHYLEA4",
                "Name": "offer letter",
                "Document_Type__c": "Company",
                "isActive__c": true,
                "ValidFromYear__c": "2022",
                "ValidToYear__c": "2025",
                "icon": "utility:preview"
            },
            {
                "Id": "a0Pfj000001LKETEA4",
                "Name": "home loan",
                "Document_Type__c": "Property",
                "isActive__c": true,
                "ValidFromYear__c": "2022",
                "ValidToYear__c": "2045",
                "icon": "utility:preview"
            }
        ]
    },
    {
        "year": "2025",
        "docs": [
            {
                "Id": "a0Pfj000001Kcq9EAC",
                "Name": "Offer Letter",
                "Document_Type__c": "Company",
                "isActive__c": false,
                "ValidFromYear__c": "2025",
                "ValidToYear__c": "2026",
                "icon": "utility:preview"
            }
        ]
    }
];
    handle(){
        console.log("Called Handle");
        let filter1 =   "Identity";
        let filter2 = true;
        let testData = [];
        this.json.forEach(element2 => {
            element2.docs.forEach(element=>{
                if(element.Document_Type__c == filter1 && element.isActive__c == filter2){
                console.log(JSON.stringify(element));
                testData = [...testData,element];
            }
            })
            
        }); 

        console.log("DAta---> " + JSON.stringify(testData));
    }

    connectedCallback(){
        this.handle();
    }

    data;
    recievedData(event){
        console.log('Running in parent');
        this.data=event.detail;
        console.log('Data -->', this.data);
    }
}