import { LightningElement ,track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountController3.getAccounts';
export default class Practice3 extends LightningElement {

    @track accounts = [];
    @track error;

    handleLoadAccount(){
        alert('Test');
        getAccounts()
        .then((result) => {

            this.accounts=result;
            this.error=undefined;
            
        }).catch((err) => {
            this.error=error;
            this.accounts=[];
        });

    }

}