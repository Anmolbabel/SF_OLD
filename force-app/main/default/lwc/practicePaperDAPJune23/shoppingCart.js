import { api,track } from 'lwc';
import LightningModal from 'lightning/modal';
import { subscribe, createMessageContext,unsubscribe } from "lightning/messageService";
import msgService from '@salesforce/messageChannel/newMessage__c';
export default class ModalDemo extends LightningModal {
    @api header = 'Select an Option';
    @api body = 'Select an option:';
    @api products=[];
    @track productsData=[];
    totalPrice=0;
    context=createMessageContext();
    @api label;
    //disableClose = true;
    // handleOptionClick(e) {
    //     const { target } = e;
    //     this.close(parseInt(target.dataset.id, 10));
    // }

    updateProduct(event){
        console.log(JSON.stringify(event.detail));
        
        // this.dispatchEvent(new CustomEvent('updateproductparent', {
        //     detail: {
        //         message: 'Increased count to ',
        //         productData : event.detail.productData
        //     }
        // }));

        this.products = event.detail.productData;
        this.productsData = this.products;
        console.log("Updated Products");
        console.log(JSON.stringify(this.productsData));
        this.calculatePrice();
        this.template.querySelector("c-shopping-cart-checkout").updatePriceFromParent(this.totalPrice);
    }

    connectedCallback(){
        this.productsData = this.products;
        console.log('In Connected Call');
        this.sub=subscribe(this.context,msgService,(message)=>{
            console.log(message.message);
            this.handleMessage(message);
            this.calculatePrice();
            this.template.querySelector('c-shopping-cart-items').refreshTable(this.productsData);
            
        });
        console.log('Subscribed');  
        //UNsubcribing at the same time  will result in not receiving of data
        console.log("Inside Connected Callback ----> " + JSON.stringify(this.productsData));
        this.calculatePrice();
        console.log('Exit Connected Call');
    }


    handleMessage(message){
        console.log("Inside Handle Message ---> " + JSON.stringify(message.message));
        this.productsData = null;
        this.productsData = [...message.message];
        
        
    }

    disconnectedCallback(){
        unsubscribe(this.sub);
        console.log('Unsubscribed');
        this.sub=null;
        console.log('Disconnected Call Back Ran');
    }

    closeModal(){
        console.log("closiing modal");
        this.close(this.productsData);
    }

    getProduct(event){
        console.log("In Modal Product Name---> " + event.detail.productName);

        
        //console.log("Closing Modal");
        //this.close();
        //console.log("Closed Modal");
        this.dispatchEvent(new CustomEvent('getproduct', {
            detail: {
                productName : event.detail.productName,
                productsData : this.productsData 
            }
        }));
    }

    calculatePrice(){
        this.totalPrice =0;
        this.productsData.forEach(element =>{
            this.totalPrice += element.Price * element.Quantity;
        });
        console.log(this.totalPrice);
    }

    // Optional override default 'medium' size
    // @api size = 'large';
}