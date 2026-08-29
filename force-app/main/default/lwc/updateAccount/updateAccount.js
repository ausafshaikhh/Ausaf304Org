import { LightningElement, wire,api,track } from 'lwc';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import updateAccount from '@salesforce/apex/AccountHandler.updateAccount';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry';

export default class UpdateAccount extends LightningElement {
    @api recordId;
    value='';
    recordTypeId;           
    @track options = [];           
           

    
    @wire(getObjectInfo, { objectApiName: ACCOUNT_OBJECT })
    objectInfo({ data, error }) {
        if (data) {
            this.recordTypeId = data.defaultRecordTypeId;
        } else if (error) {
            console.log(error);
        }
    }

    
    @wire(getPicklistValues, { recordTypeId: '$recordTypeId', fieldApiName: INDUSTRY_FIELD})
    picklistHandler({ data, error }) {
        if (data) {
            
            this.options = data.values.map(v => ({ label: v.label, value: v.value }));
        } else if (error) {
           console.log(error);
        }
    }

    handleChange(event) {
        this.value = event.detail.value;
        
       }

       handleClick(){
          if (!this.recordId) {
            this.dispatchEvent(new ShowToastEvent({
                title: 'Error',
                message: 'Please select an account',
                variant: 'error'
            }));
            
            return;
        }
           if (!this.value) {
            this.dispatchEvent(new ShowToastEvent({
                title: 'Error',
                message: 'Please select an industry',
                variant: 'error'
            }));
            return;
           }
            

        updateAccount({id:this.recordId,industry:this.value})
        .then(result=>{
          this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Account Updated',
                variant: 'success'
            })
          )    
        
        })

}
}