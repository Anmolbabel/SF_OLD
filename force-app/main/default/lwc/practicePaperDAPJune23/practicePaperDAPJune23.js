import { LightningElement,wire } from 'lwc';
import getRecords from '@salesforce/apex/ProductController.getRecords';
import ModalDemo from './shoppingCart';
import { publish, createMessageContext } from "lightning/messageService";
import msgService from '@salesforce/messageChannel/newMessage__c';

export default class PracticePaperDAPJune23 extends LightningElement {

    data =[];
    products=[];
    numberOfProducts;
    @wire(getRecords) wiredRecords ({error,data}){
        if(data){
            //this.data = data;
            data.forEach(element=>{
                let map = {Name : '',Description : '', Price : '', Image : '',Quantity: 0,dynamicIcon:''};
                map.Name= element.Name;
                map.Description = element.Description;
                map.Price = element.PricebookEntries[0].UnitPrice;
                map.Image = element.Image__c;
                map.dynamicIcon = 'utility:down';
                this.data = [...this.data , map];
            })
            console.log('Original Data ---> ' + JSON.stringify(data));
        }else{
            console.log(error);
        }

        console.log('Modified Data ---> ' + JSON.stringify(this.data));         
        
    }

    connnectedCallback(){

    }

    handle(event){
        console.log('event.detail -->  ' + JSON.stringify(event.detail));

        console.log('event.target ---> ' + JSON.stringify(event.target.dataset));

        this.data.forEach(element=>{
            console.log("Inside Loop");
            if(element.Name == event.target.dataset.name){
                console.log("Inside Loop If");
                let flag = true;
                this.products.forEach(productElement =>{
                    console.log("Inside Second Loop");
                    if(productElement.Name == element.Name){
                        productElement.Quantity++;
                        flag = false;
                    }
                })
                console.log('Elelemt Outside FLag ---> ' + JSON.stringify(element));
                if(flag){
                    let a = {...element};
                    a.Quantity++;
                    console.log('Element Quantity --> ' + JSON.stringify(element));
                    console.log('a ---> ' + JSON.stringify(a));
                    this.products = [...this.products , a];

                }

            }
        });
        this.numberOfProducts = this.products.length;
        console.log(JSON.stringify(this.products));


    }

    async handleClick(){
        console.log('Opening Modal');
        //let checkForModalClose = true;
        let temp= await ModalDemo.open({
            // LightningModal   
            size: 'large',
            label: "Shopping Cart" ,
            // ModalDemo
            header: 'Select an Option',
            body: 'Select an option:',
            products : this.products,
            ongetproduct: (e) =>{
                console.log("In MAin ---> " + e.detail.productName);
                
                console.log(JSON.stringify("Products in Closing Modal---> " + JSON.stringify(e.detail.productsData)));
                // Important - If i update the products directly using e.detail.prodcutsData without JSOn parsing then you wont be able
                //              to update the products here since it will gonna point to childs productsData
                this.products = JSON.parse(JSON.stringify(e.detail.productsData));
                this.findProducts(e.detail.productName);
                //checkForModalClose = false;
            }
        });
        if(temp ){
            this.products = JSON.parse(JSON.stringify(temp));
        }
        console.log(JSON.stringify(this.products));
        this.numberOfProducts = this.products.length;
        //console.log('Opened Modal');
    }

    findProducts(productName){
        let temp =this.data.find(element => element.Name == productName);
        console.log("THe Element ---> " + JSON.stringify(temp));
        let checkForInProducts = false;
        this.products.forEach(element =>{
            if(element.Name == temp.Name){
                console.log("Inside Loop --> "+ temp.Name);
                checkForInProducts = true;
                console.log(element.Quantity);
                element.Quantity++;
                console.log("Updated Product Quantity --> " + JSON.stringify(this.products));

            }
        });
        console.log("Outside Loop");
        if(!checkForInProducts){
            //Need to Update Quatity from 0 to 1 in Temp and then push 
            temp.Quantity =1;   
            this.products.push(temp);
        }

        console.log("Products List ---> " + JSON.stringify(this.products));
        this.handleMessage();
        //this.handleClick();
    }

    context = createMessageContext();
    handleMessage(){
        console.log('IN create Context');
        this.message = "Okk";
        console.log('IN create Context ->' + this.message);
        const payload={message:this.products};
        console.log('IN create Context-->' + payload);
        publish(this.context,msgService,payload);
        console.log('Exit Create Context');
    }

}