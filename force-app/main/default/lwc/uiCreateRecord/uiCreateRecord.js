import { LightningElement } from 'lwc';
import {createRecord} from 'lightning/uiRecordApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import NAME_FIELD from '@salesforce/schema/Account.Name';
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry';


export default class UiCreateRecord extends LightningElement {
    name;
    industry;
    handleCreate(){
        const fields={};
        fields[NAME_FIELD.fieldApiName]=this.name;
        fields[INDUSTRY_FIELD.fieldApiName]=this.industry;
        const recordInput={apiName:ACCOUNT_OBJECT.objectApiName,fields};
        createRecord(recordInput).then(account=>{
            console.log('Account Created'+account.id);
        }).catch(error=>{
            console.log('Error'+error);
        });
    }
}