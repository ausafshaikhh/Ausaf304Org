import { LightningElement,wire,track } from 'lwc';
import createAccount from '@salesforce/apex/AccountHandler.createAccount';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class CreateAccount extends LightningElement {
    name='';
    Industry='';
    

    

    handleNameChange(event){
        this.name = event.target.value;
        
        
        
    }

    handleIndustryChange(event){
        this.Industry = event.target.value;
    }

    handleClick(){
        createAccount({name:this.name,industry:this.Industry})
        .then(result=>{
            console.log(result);
            this.dispatchEvent(new ShowToastEvent({
                title:'Success',
                message:'Account Created',
                variant:'success'
            }));
        })
        .catch(error=>{
            console.log(error);
            this.dispatchEvent(new ShowToastEvent({
                title:'Error',
                message:'Account Not Created',
                variant:'error'
            }));
        })
    }
}