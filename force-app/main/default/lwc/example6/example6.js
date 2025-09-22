import { LightningElement } from 'lwc';
import createAccount from "@salesforce/apex/AccountProvider.createAccount";


export default class Example6 extends LightningElement {

    accountObject={'SobjectType':'Account'}
    createAccountHandler(){
        
        this.accountObject.Name = this.template.querySelector('lightning-input[data-formfield="accountName"]').value;
        this.accountObject.Type = this.template.querySelector('lightning-input[data-formfield="accountType"]').value;
        this.accountObject.Rating = this.template.querySelector('lightning-input[data-formfield="accountRating"]').value;
        this.accountObject.SLA__c = this.template.querySelector('lightning-input[data-formfield="accountSla"]').value;
        
        alert(this.accountObject.Name);
         createAccount({ objAccount: this.accountObject })
          .then(result => {
            console.log('Result', result);
          })
          .catch(error => {
            console.error('Error:', error);
        });

    }
}