import { LightningElement,api } from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';

export default class ViewRecord extends LightningElement {
    @api recordId;

    editform=false;
    l='Edit';
    handleEdit(){
        this.editform=true;
        
    }

    handleCancel(){
        this.editform=false;
    }

    handleSuccess(event){
        this.dispatchEvent(new ShowToastEvent({
            title:'Success',
            message:'Record Updated '+this.recordId,
            variant:'success'
        }));
    }
}