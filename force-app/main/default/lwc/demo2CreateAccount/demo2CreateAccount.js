import { LightningElement } from 'lwc';

export default class Demo2CreateAccount extends LightningElement {

    accountName;
    createAccount(){
        this.accountName=this.template.querySelector('lightning-input').value;
        alert(this.accountName);
        
    }
}