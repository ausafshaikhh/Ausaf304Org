import { LightningElement,api } from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import NAME_FIELD from '@salesforce/schema/Account.Name';
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry';
import PHONE_FIELD from '@salesforce/schema/Account.Phone';


export default class NewRecordForm extends LightningElement {
    @api recordId;
    fields=[NAME_FIELD,INDUSTRY_FIELD,PHONE_FIELD];

    handleSuccess(event){
        this.dispatchEvent(new ShowToastEvent({
            title:'Success',
            message:'Record Updated'+event.detail.Id,
            variant:'success'
        }));
    }

}