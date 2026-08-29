import { LightningElement,wire,track} from 'lwc';
import fetchAccounts from '@salesforce/apex/AccountHandler.fetchAccounts';
import deleteAccount from '@salesforce/apex/AccountHandler.deleteAccount';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';


export default class DeleteAccounts extends LightningElement {
    columns= [
            {label:'Name',fieldName:'Name',type:'text'},
            {label:'Phone',fieldName:'Phone',type:'phone'},
            {label:'Website',fieldName:'Website',type:'url'},
            {label:'Industry',fieldName:'Industry',type:'text'}
        ]
    @track data;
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
    
    handleClick(event){
        deleteAccount({i:event.target.value})
        .then(result=>{
            console.log(result);
        
        this.dispatchEvent(new ShowToastEvent({
            title:'Success',
            message:'Account Deleted',
            variant:'success'}));

   

    
    })
}
}