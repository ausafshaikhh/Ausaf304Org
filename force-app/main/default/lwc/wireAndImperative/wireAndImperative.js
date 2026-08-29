import { LightningElement,wire,track,api } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';
import updateAccountPhone from '@salesforce/apex/AccountHandler.updateAccountPhone';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class WireAndImperative extends LightningElement {

    @api recordId;
    @track account={id:'',name:'',phone:''};
    @track phone='';
    

    @wire(getRecord,{
            recordId: `${recordId}`,
            fields:['Account.Id','Account.Name','Account.Phone']})
    getRecord({error,data}){
        if(data){
            
          this.account = {
                id: data.fields.Id.value,
                name: data.fields.Name.value,
                phone: data.fields.Phone.value
            };
            this.phone = data.fields.Phone.value;

            console.log(this.account);

        } else if(error){
            console.log(error);
        }
    }
    

    

    handlePhoneChange(event){
        this.phone = event.target.value;
    }

    handleClick(event){
        updateAccountPhone({id:event.target.value,phone:this.phone}).then(
            (result)=>{
                this.dispatchEvent(new ShowToastEvent({
                    title:'Success',
                    message:'Account Updated',
                    variant:'success'
                }));
            }
        ).catch(error =>{
            console.log(error);
            this.dispatchEvent(new ShowToastEvent({
                title:'Error',
                message:error.body.message,
                variant:'error'
            }));
        })
    }
}