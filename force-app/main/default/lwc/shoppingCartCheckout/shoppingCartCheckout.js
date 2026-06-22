import { LightningElement,wire,api } from 'lwc';
import getRecords from '@salesforce/apex/CouponCartController.getRecords';
export default class ShoppingCartCheckout extends LightningElement {
    @api totalPrice;
    @api prodcuts;
    totalDiscount;
    //totalPriceAfterDiscount;
    productName;
    quantity;
    couponName;
    toDisplayString;
    flag=false;
    couponData=[];
    @wire (getRecords) records({error,data}){
        if(data){   
            this.couponData = data;
        }else{
            console.log(error);
        }
    }
    
    connectedCallback(){
        console.log("Inside Shopping Cart Checkout Connected Callback---> " + this.totalPrice);
        //this.totalPriceAfterDiscount = this.totalPrice;
    }
    @api
    updatePriceFromParent(value){
        console.log("Updated Price--> " +value)
    }

    handleApply(){
        let a = this.template.querySelector('[data-id = "input-text"]').value;
        if(a){
            this.couponData.forEach(element=>{
                if(a== element.Name){

                    this.flag = true;
                    this.couponName = element.Name;
                    if(element.Discount__c){
                        this.totalDiscount = element.Discount__c;
                        //this.totalPriceAfterDiscount();
                    }

                    if(element.Product_Name__c && element.Quantity__c){
                        this.productName = element.Product_Name__c;
                        this.quantity = element.Quantity__c;
                        this.getProductsList();
                    }
                    

                }
            })
        }
        if(this.flag){
            this.toDisplayString = this.couponName + " Applied Successfully!"
        }
        console.log(a);

    }

    refreshCoupon(){
        // to refresh the coupon on change of Coupons
    }

    getProductsList(){
        this.dispatchEvent(new CustomEvent('getproduct', {
            detail: {
                productName : this.productName,
                quantity : this.quantity
            }
        }));
    }

    calculatePriceAfterDiscount(){
        //this.totalPriceAfterDiscount = this.totalPrice * (0.01 * (100-this.totalDiscount));

    }

    get totalPriceAfterDiscount(){
        if(this.totalDiscount){
            return this.totalPrice * (0.01 * (100-this.totalDiscount));
        }else{
            return this.totalPrice;
        }
         
    }
}