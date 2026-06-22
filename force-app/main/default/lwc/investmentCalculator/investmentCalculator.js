import { LightningElement,api,track } from 'lwc';
import {loadScript} from 'lightning/platformResourceLoader';
 import chartjs from '@salesforce/resourceUrl/chartjs2'; 


 
export default class InvestmentCalculator extends LightningElement {

    data = {
 labels: [
 'Invested Amount',
 'Ext. Returns'
 ],
 datasets: [{
 label: 'My First Dataset',
 data: [100,50],
 backgroundColor: [
 'rgb(185, 173, 176)',
 'rgb(54, 162, 235)',
 ],
 hoverOffset: 4,
 borderWidth: 0
 }]
 };
config = {
 type: 'doughnut',
 data: this.data,
 options: {
 responsive: true,
 plugins: {
 legend: {
 position: 'right'
 }
 },
 animation: {
 animateScale: true,
 animateRotate: true
 }
 }
 };
    chart;
    // flag = true means SIP and false means LUMp sum
    @api flag;
    @track totalInvestment = 500;
    estReturns = 1;
    timePeriod =1;
    @track totalReturns = 500;
    // handleChange(event){
    //     console.log(JSON.stringify(event.detail));
    //     console.log(event.target.value);    
    // }

    get totalValue(){
        return this.totalInvestment + this.totalReturns;
    }
    change(event){
        // console.log(this.totalInvestment);
        // console.log(JSON.stringify(event.target));
         console.log(JSON.stringify(event.target.dataset));
        // console.log(JSON.stringify(event.detail));
        // console.log("Changing");

        if(event.target.dataset.id == "totalInvestment"){
            this.totalInvestment = event.detail.value;
        }else if(event.target.dataset.id == "estReturns"){
            this.estReturns = event.detail.value;
        }else{
            this.timePeriod = event.detail.value;
        }

        this.changeReturns();
    }

    changeReturns(){
        console.log("Flag value ---> " + this.flag);
        if(this.flag){
            //let a = this.totalInvestment^ this.timePeriod;
            console.log("Inside flag");
            let divisionReturn = this.estReturns/100;
            console.log("Division Return--->  " + divisionReturn);
            let temp = 1+divisionReturn;
            console.log(temp);
            let power = this.timePeriod-1;
            let totalInvestmentReturn = (Math.pow(temp , power))/divisionReturn ;
            console.log("Return Time ---> " + totalInvestmentReturn);
            this.totalReturns = this.totalInvestment * (totalInvestmentReturn);
            console.log("Total Return ---> " + this.totalReturns);
            

        }else{
            console.log("Inside False flag");
            let divisionReturn = this.estReturns/100;
            console.log("Division Return--->  " + divisionReturn);
            let temp = 1+divisionReturn;
            console.log(temp);
            let totalInvestmentReturn = (Math.pow(temp , this.timePeriod)) ;
            console.log("Return Time ---> " + totalInvestmentReturn);
            this.totalReturns = this.totalInvestment * (totalInvestmentReturn);
            console.log("Total Return ---> " + this.totalReturns);

        }
        this.renderedCallback();
    }
    isChartJsInitialized = false;
    renderedCallback() {
        // if (this.isChartJsInitialized) {
        // return;
        // }

        if (this.chart) this.chart.destroy();
        this.isChartJsInitialized = true;
        Promise.all([
        loadScript(this, chartjs)
        ])
        .then(() => {
            console.log('script loaded:', chartjs);
            const ctx = this.template.querySelector('canvas')
            .getContext('2d');
            this.chart = new window.Chart(ctx, {
                                    type: 'doughnut',
                                    data: {
                                    labels: ['Invested Amount', 'Return'],
                                    datasets: [{
                                    label: 'Money',
                                    data: [this.totalInvestment,this.totalReturns],
                                    backgroundColor: [
                                    'rgba(255, 99, 132, 0.5)',
                                    'rgba(54, 162, 235, 0.5)'
                                    ]
                                    }]
                                    },
                                    options: {
                                    responsive: true,
                                    maintainAspectRatio: false,
                                    title: {
                                    display: true,
                                    text: "Lead Sources"
                                    }
                                    },
                                    });
            this.handleChange();
            })
        .catch(error => {
            console.log('Error loading Chart.js');
            console.log(JSON.stringify(error));
        });
 }
}