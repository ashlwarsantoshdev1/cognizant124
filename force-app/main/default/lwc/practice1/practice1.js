import { LightningElement,wire } from 'lwc';
import getAccounts from '@salesforce/apex/AccountController1.getAccount';
export default class Practice1 extends LightningElement {

    @wire(getAccounts) accounts;

}