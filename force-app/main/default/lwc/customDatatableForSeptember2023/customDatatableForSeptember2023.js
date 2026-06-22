import { LightningElement,api,track } from 'lwc';
import LightningDatatable from 'lightning/datatable';
export default class CustomDatatableForSeptember2023 extends LightningElement {
    connectedCallback(){
        console.log("Inside connected Callback");
        console.log(window.location.origin);
        this.copyData = JSON.parse(JSON.stringify(this.data));
    }
    @api conflag;
    @api options=[];
    renderedCallback(){ 
        let originLink = window.location.origin;
        // if(this.conflag){
        //     this.copyData = JSON.parse(JSON.stringify(this.data));
        //     this.conflag = false;
        // }
        //this.copyData = JSON.parse(JSON.stringify(this.data));
        // this.copyData.forEach(element=>{
        //     element.hrefLink = originLink + "/" + element.Id;
        //     console.log(element.hrefLink);
        // });
        console.log(JSON.stringify(this.data))
        console.log("Inside Rendered Callback");
        console.log(JSON.stringify(this.options));
        this.options.forEach(element => {
            let temp = element.value;
            console.log("temp---> " + temp)
            console.log("Inside options");
            this.template.querySelectorAll('[data-id="'+temp +  '"]').forEach(element2 => {
                console.log("Inside QUery Selector");
                if(temp == "Warm"){
                    element2.style.color="blue";
                }else if(temp == "Hot"){
                    element2.style.color="red";
                }else{
                    element2.style.color="green";
                }
                
            });
            //this.template.querySelector('[data-id="Warm"]').style.color="yellow";
        });
        
        // this.template.querySelectorAll('[data-id="Hot"]').forEach(element => {
        //     element.style.color="yellow";
        // });
        // this.template.querySelectorAll('[data-id="Warm"]').forEach(element => {
        //     element.style.color="yellow";
        // });
    }
    @api data = [
        {Id : 1,Name : "Anmol",Industry : "Okk" , Rating : 3,Style : "color:yellow"},
        {Id : 2,Name : "Test" ,Industry : "T1" , Rating : 3,Style : "color:red"}
    ]; 
    @track copyData=[];
    @api coloumns = [
                        {
                            label: "Account Name",
                            fieldName: "Name",
                            editable : "true",
                            
                        },
                        {
                            label: "Industry",
                            fieldName: "Industry",
                            type : "customPicklist",
                            editable:"true",
                            typeAttributes : {
                                options : {fieldName : "pickListOption"},
                                value : {fieldName : "Industry"},
                                context : {fieldName : "Id"}
                            },
                            cellAttributes: {
                            class: { fieldName: "industryColor" },
                            },
                        },
                        {
                            label: "Website",
                            fieldName: "Website",
                            editable : "true",
                            
                        },
                        {
                            label: "Phone",
                            fieldName: "Phone",
                            editable : "true",
                            
                        },
                        {
                            label: "Rating",
                            type: "customNumber",
                            fieldName: "Rating",
                            editable : "true",
                            typeAttributes: {
                            status: { fieldName: "status" },
                            },
                            cellAttributes: {
                            class: "slds-text-color_destructive",
                            },
                        }
                        ];
    selectedRows = [];
    handleClick(event){
        console.log(event.target.checked);
        const isChecked = event.target.checked;
        const row2 = event.target.closest('tr');
        const cells = row2.querySelectorAll('th, td');
        let rowData = {};
        //console.log(cells[0].innerText)
        rowData["Id"] = cells[0].innerText; 
        this.coloumns.forEach((col,i)=>{
            console.log("Inside For Each --> ");
            rowData[col.fieldName] = cells[i+1].innerText;
        })

        if(isChecked){
            this.selectedRows.push(rowData)
        }else{
            this.selectedRows = this.selectedRows.filter(item => item.Name !== rowData.Name);
        }

        console.log("ROw Data ---> " + JSON.stringify(this.selectedRows));
        for(var i=0; i<cells.length;i++){
            console.log(cells[i].innerText);
        }
        const firstColData = cells[1].innerText;
        console.log("Inside Handle Click ---> " + firstColData);
        console.log(JSON.stringify(event));
        console.log("Event Detail ----> " + JSON.stringify(event.detail.value));
        //var grid = document.getElementById("table1");
        //var temp = this.template.querySelectorAll('input');
        console.log("Found temp");
        // for(var i=0; i<temp.length;i++){
        //     if(temp[i].checked){
        //         var row = temp[i].parentElement.parentElement;
        //         console.log(row.cells[1].innerHtml);
        //         console.log(JSON.stringify(temp));
        //     }
        // }
        console.log("okok");
        this.sendRecords();
    }

    sendRecords(){
        console.log("Sending DAta");
        let sendId = [];
        this.selectedRows.forEach(element=>{
            sendId.push(element.Id);
        })
        this.dispatchEvent(new CustomEvent('getdata', {
            detail: sendId
        }));
        console.log("Sent Data");
    }

    @api 
    updatedata(){
        console.log("Inside Child");
        this.copyData = JSON.parse(JSON.stringify(val));
    }


    handle(event){
        console.log("Inside Handle Event");
        let a=this.template.querySelector('.pin');
        console.log(a);
        a.disabled=false;
    }
}