import { LightningElement ,track} from 'lwc';
import getAccounts1 from '@salesforce/apex/AccountController.getAccounts1';
export default class FetchAccountList1 extends LightningElement {

    @track accounts;
    @track error;
    connectedCallback(){
        this.fetchAccounts();
    }

    fetchAccounts(){
        getAccounts1()
          .then(result => {
            this.accounts=result;
            console.log('Result', result);
          })
          .catch(error => {
            console.error('Error:', error);
            this.error=error;
            this.accessKey=undefined;
        });
    }



}