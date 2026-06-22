import LightningDatatable from 'lightning/datatable';
import customImage2 from './customImage.html'
export default class CustomDatatableForCart extends LightningDatatable {
    static customTypes = {
        customImage : {
            template : customImage2,
            typeAttributes : ['title']
        }
    }
}