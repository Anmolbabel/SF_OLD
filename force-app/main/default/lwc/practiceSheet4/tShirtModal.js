import { api } from 'lwc';
import LightningModal from 'lightning/modal';

export default class ModalDemo extends LightningModal {
    @api rating;
    @api price;
    @api stockStatus;
    @api description;
    @api header;
    @api body = 'Select an option:';
    @api options = [];

    handleOptionClick(e) {
        const { target } = e;
        this.close(parseInt(target.dataset.id, 10));
    }

    // Optional override default 'medium' size
    // @api size = 'large';
}