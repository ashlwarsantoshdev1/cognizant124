import { LightningElement } from 'lwc';

export default class Example4 extends LightningElement {

firstName

showData(){
    this.firstName=this.template.querySelector("lightning-input").value;
} 

}