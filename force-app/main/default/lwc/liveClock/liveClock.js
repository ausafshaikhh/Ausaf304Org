import { LightningElement,track } from 'lwc';

export default class LiveClock extends LightningElement {
    @track time;
    
    connectedCallback(){
        this.time = new Date().toLocaleTimeString();
        setInterval(()=>{
            this.time = new Date().toLocaleTimeString();
        },1000);
    }
    
    disconnectedCallback(){
         clearInterval();
    }

}