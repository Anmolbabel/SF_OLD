import { LightningElement,track } from 'lwc';
import ModalDemo from './tShirtModal';
export default class PracticeSheet4 extends LightningElement {

    Jsonstr2 = " Anmol \" okk "
    products =[];
    @track displayingProducts=[];
    // category;
    // rating;
    // price;
    displayingFormat = {Category : "All", Rating:"All",Price : "All"};
    Jsonstr = {
      categories: [
        {
          id: 1,
          name: "Electronics",
          products: [
            {
              id: 101,
              name: "Smartphone",
              description: "Latest model smartphone with a 6.5-inch display.",
              price: 699,
              stockStatus: "In Stock",
              image: "https://freestocks.org/fs/wp-content/uploads/2018/05/iphone_on_a_wooden_bench-1024x683.jpg",
              rating: 5,
              reviews: [
                {
                  user: "Rahul Sharma",
                  rating: 5,
                  comment: "Amazing phone, great value for money!"
                }
              ]
            },
            {
              id: 102,
              name: "Laptop",
              description: "A high-performance laptop with Intel i7 processor.",
              price: 999,
              stockStatus: "Out of Stock",
              image: "https://freestocks.org/fs/wp-content/uploads/2018/01/man_working_on_two_notebooks-1024x683.jpg",
              rating: 3,
              reviews: [
                {
                  user: "Priya Verma",
                  rating: 3,
                  comment: "Decent laptop but a bit overpriced."
                }
              ]
            }
          ]
        },
        {
          id: 2,
          name: "Clothing",
          products: [
            {
              id: 201,
              name: "T-shirt",
              description: "Comfortable cotton t-shirt available in various colors.",
              price: 25,
              stockStatus: "In Stock",
              image: "https://freestocks.org/fs/wp-content/uploads/2016/09/man_holding_a_camera-1024x683.jpg",
              rating: 3,
              reviews: [
                {
                  user: "Ankit Mehra",
                  rating: 3,
                  comment: "Good fit, but color faded after one wash."
                }
              ]
            }
          ]
        },
        {
          id: 3,
          name: "Home Appliances",
          products: [
            {
              id: 301,
              name: "Air Conditioner",
              description: "Energy-efficient AC with smart controls.",
              price: 499,
              stockStatus: "In Stock",
              image: "https://freestocks.org/fs/wp-content/uploads/2020/07/demaged_kids_chair_in_a_vintage_interior-1024x683.jpg",
              rating: 4,
              reviews: [
                {
                  user: "Sneha Iyer",
                  rating: 4,
                  comment: "Cools the room quickly and operates quietly."
                }
              ]
            }
          ]
        }
      ]
    };
    
    categoryOption=[{ label: 'All', value: 'All' }];
    connectedCallback(){
      
      console.log(JSON.stringify(this.displayingFormat));
      this.Jsonstr.categories.forEach(element => {
            this.categoryOption.push({ label: element.name, value: element.name });
            this.products.push(...element.products);
        })
        this.displayingProducts=this.products;
        console.log(this.categoryOption);
        console.log(JSON.stringify(this.products));

      
    }

    priceOption = [{ label: 'All', value: 'All' },
                    { label: 'Low To High', value: 'lowToHigh' },
                    { label: 'High To Low', value: 'highToLow' }];

    ratingOption = [{ label: 'All', value: 'All' },
                    { label: 'Low To High', value: 'lowToHigh' },
                    { label: 'High To Low', value: 'highToLow' }];

    async handle(event){
      //console.log('Yoo');
      let a =[];
      console.log(JSON.stringify(event.target.dataset.name));
      this.products.forEach(element=>{
        if(element.name == event.target.dataset.name){
           a=element;
        }
      });
      //console.log(a);
      const result = await ModalDemo.open({
            // LightningModal
            size: 'large',
            // ModalDemo
            header: a.name,
            body: 'Select an option:',
            rating : a.rating,
            description : a.description,
            price : a.price,
            stockStatus : a.stockStatus,
        });
    }

    handleChange(event){
      console.log(JSON.stringify(event.target.dataset.name));
      if(event.target.dataset.name == "Categories"){
        this.displayingFormat.Category = event.detail.value; 
        console.log(event.detail.value);
      }
      if(event.target.dataset.name == "Rating"){
        this.displayingFormat.Rating = event.detail.value; 
      }
      if(event.target.dataset.name == "Price"){
        this.displayingFormat.Price = event.detail.value; 
      }
      console.log(JSON.stringify(this.displayingFormat));
      this.addProducts();
    }

    addProducts(){

      this.displayingProducts=[];
      console.log(JSON.stringify(this.displayingFormat));
      this.Jsonstr.categories.forEach(element=>{
        console.log(this.displayingFormat.Category +  "--->" + element.name);
        if(this.displayingFormat.Category == "All"){
          this.displayingProducts.push(...element.products);
        }else{
          if(this.displayingFormat.Category == element.name){
            console.log('INside');
            this.displayingProducts.push(...element.products);
          }
        }
      });
      
      if(this.displayingFormat.Price == 'lowToHigh'){
        console.log('Sorting');
        this.displayingProducts.sort((element1,element2) => element1.price-element2.price );
      }else if(this.displayingFormat.Price == "highToLow"){
        this.displayingProducts.sort((element1,element2) => element2.price-element1.price );
      }

      if(this.displayingFormat.Rating == 'lowToHigh'){
        this.displayingProducts.sort((element1,element2) => element1.rating-element2.rating );
      }else if(this.displayingFormat.Rating == 'highToLow'){
        this.displayingProducts.sort((element1,element2) => element2.rating-element1.rating );
      }



      console.log(JSON.stringify(this.displayingProducts));

    }
}