import { LightningElement } from 'lwc';
import createAccount from "@salesforce/apex/AccountProvider.createAccount"

export default class Example5 extends LightningElement {

    accountName
    createAccountHandler(){
        this.accountName=this.template.querySelector("lightning-input").value;
        console.log('Account Name'+this.accountName);
        createAccount({ accName: this.accountName })
          .then(result => {
            console.log('Result', result);
          })
          .catch(error => {
            console.error('Error:', error);
        });
        
    }
    
    
}