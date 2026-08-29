import { LightningElement,wire } from 'lwc';
import fetchAccounts from '@salesforce/apex/AccountHandler.fetchAccounts';

export default class FetchAccount extends LightningElement {
    columns= [
        {label:'Name',fieldName:'Name',type:'text'},
        {label:'Phone',fieldName:'Phone',type:'phone'},
        {label:'Website',fieldName:'Website',type:'url'},
        {label:'Industry',fieldName:'Industry',type:'text'}
    ]
data;
error;
@wire (fetchAccounts)
    wiredAccounts({error,data}) {
        if(data) {
            this.data = data;
            console.log('data is ',data);
        } else if(error) {
            this.error = error;
            console.log('error is ',error);
        }
    }



}