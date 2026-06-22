import { LightningElement,api,track } from 'lwc';
import { RefreshEvent } from "lightning/refresh";
export default class ShoppingCartItems extends LightningElement {
    @api products =[];
    @track productsData =[];
    draftValues=[];
    tempDraftValues = [];
    columns = [
        { 
        label: 'Image',
        fieldName: 'Image',
        type: 'customImage', // custom column type for image    
            typeAttributes: {
                title: { fieldName: 'Image' }
            }
        },
        { label: 'Description', fieldName: 'Description' },
        { label: 'Quantity', fieldName: 'Quantity',type: 'number',editable : true },
        { label: 'Price', fieldName: 'Price', type: 'currency',editable : true  },
        {   
            type: 'button',
            typeAttributes: { iconName: 'utility:close', name: 'action' },
            cellAttributes: {style: 'transform: scale(1.1)'}
        }

    ];
    connectedCallback(){
        console.log("Products List ---> " + JSON.stringify(this.products));
        this.productsData = JSON.parse(JSON.stringify(this.products));;
        console.log("Products data -----> "+ this.productsData);
    }
    // renderedCallback(){
    //     console.log("Inside Rendered Callback");
    //     console.log("Products List ---> " + JSON.stringify(this.products));
    //     this.productsData = this.products;
    //     console.log("Products data -----> "+ this.productsData);
    // }
    handleSave(event){
        this.draftValues = event.detail.draftValues;
        let temp;
        for (let i = 0; i < this.productsData.length; i++) {
            let b = "row-" + i;
            
            
            console.log('b----> ' + b);
            this.draftValues.forEach(element=>{
                if(element.Id == b){
                    console.log('INside If');
                    console.log(JSON.stringify(element));
                    console.log(" Type of ELement ---> " + typeof element.Quantity);
                    console.log(" Type of ELement ---> " + typeof element.Price);
                    console.log("Quantity Of Element --> " + element.Quantity);
                    // a= 5;
                    // console.log("Type of Element after Number ---> " + a);
                    temp =Number(element.Quantity);
                    console.log("temp ---> " + typeof temp);
                    console.log("Value of Temp ----> " + temp);
                    this.productsData[i].Quantity = temp;
                    console.log("Type of Product Quantity : " + typeof this.productsData[i].Quantity );
                    console.log(this.productsData[i].Quantity);
                    
                    //this.products[i].Price = "100";
                    console.log('Completed Quantity change');                }
            });
            //this.productsData[i].Quantity = 5;
            console.log('Outside');
            
            // console.log(b==this.draftValues[0].Id);
            // if(this.draftValues.Id == b){
            //     this.products[i].Quantity = this.draftValues.Quantity;
            // }
        }
        //this.refresh();
        console.log("Products ---> " + JSON.stringify(this.productsData));
        console.log(JSON.stringify(this.draftValues));
        this.draftValues=[];
        this.updateDataOnParent();

    }
    renderedCallback(){
        console.log("Yoo");
    }

    refresh() {
        console.log("Refreshing");
    // this will tell the view to refresh its contents
        //RefreshEvent();
        this.dispatchEvent(new RefreshEvent());
    }

    handleRowAction(event){
        console.log(event.detail.action.name);
        console.log(JSON.stringify(event.detail));
        let a =this.productsData.indexOf(this.productsData.find(element => element.Name == event.detail.row.Name));
        console.log("Data before splice ---> " + JSON.stringify(this.productsData));
        this.productsData.splice(a,1);
        console.log("Data After splice ---> " + JSON.stringify(this.productsData));
        console.log("Index of Element ---> " + a);
        console.log(event.detail.value);
        console.log(JSON.stringify(event.target));
        console.log(event.target.value);
        // Tried different Approaches to refresh the datatable after the element is being removed but notinng worked 
        //1.Refresh apex without wire doesnt work so it didnt worked
        //this.refresh();
        // 2.I thought that renderedCallback will rerender the component but its just a method which is called when component renders
        //this.renderedCallback();

        //After a lot of finding i thought that updating the draft values usually refreshes the datatable so i used that approach 
        // and it worked , but there are some update promise error on console. And these errors are only when no element is present in datatable;
        this.tempDraftValues = this.draftValues;
        this.draftValues = [];
        this.updateDataOnParent();
        
    }

    updateDataOnParent(){
        this.dispatchEvent(new CustomEvent('updateproduct', {
            detail: {
                message: 'IN Shopping Cart Items ',
                productData : this.productsData
            }
        }));
    }

    @api
    refreshTable(value){
        console.log('Updating Products --->' + JSON.stringify(value));
        this.productsData = JSON.parse(JSON.stringify(value));
        console.log("Refreshing table");
        this.draftValues = [];
    }
}